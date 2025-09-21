import { serve } from 'https://deno.land/std@0.168.0/http/server.ts'
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2'

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
}

serve(async (req) => {
  // Handle CORS preflight requests
  if (req.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders })
  }

  try {
    // Get the authorization header from the request
    const authHeader = req.headers.get('Authorization')!
    const supabase = createClient(
      Deno.env.get('SUPABASE_URL') ?? '',
      Deno.env.get('SUPABASE_ANON_KEY') ?? '',
      { global: { headers: { Authorization: authHeader } } }
    )

    // Get the photo URL from the request
    const { photoUrl } = await req.json()

    if (!photoUrl) {
      throw new Error('Photo URL is required')
    }

    // For demonstration, we'll use a mock AI analysis
    // In a real implementation, you would call an AI service like OpenAI Vision, Google Vision, etc.
    const mockAnalysis = await analyzePhotoMock(photoUrl)

    return new Response(
      JSON.stringify({ analysis: mockAnalysis }),
      {
        headers: { ...corsHeaders, 'Content-Type': 'application/json' },
        status: 200,
      },
    )
  } catch (error) {
    return new Response(JSON.stringify({ error: error.message }), {
      headers: { ...corsHeaders, 'Content-Type': 'application/json' },
      status: 400,
    })
  }
})

async function analyzePhotoMock(photoUrl: string): Promise<string> {
  // Mock AI analysis - in real implementation, call AI API
  const analyses = [
    'Это красивое фото природы с деревьями и небом.',
    'На изображении виден портрет человека с улыбкой.',
    'Фото показывает еду на столе, возможно, ужин.',
    'Изображение архитектурного здания с интересными деталями.',
    'Это фото животного, выглядит дружелюбно.',
  ]

  // Return a random analysis
  return analyses[Math.floor(Math.random() * analyses.length)]
}