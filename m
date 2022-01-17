Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n9Pf2-000325-CC
	for mharc-grub-devel@gnu.org; Mon, 17 Jan 2022 05:54:52 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35794)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stephen@balousek.net>)
 id 1n9Pey-0002xE-LY
 for grub-devel@gnu.org; Mon, 17 Jan 2022 05:54:49 -0500
Received: from [2607:f8b0:4864:20::231] (port=39582
 helo=mail-oi1-x231.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <stephen@balousek.net>)
 id 1n9Pev-0001Cw-JQ
 for grub-devel@gnu.org; Mon, 17 Jan 2022 05:54:47 -0500
Received: by mail-oi1-x231.google.com with SMTP id e81so22813216oia.6
 for <grub-devel@gnu.org>; Mon, 17 Jan 2022 02:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=balousek-net.20210112.gappssmtp.com; s=20210112;
 h=message-id:date:mime-version:user-agent:subject:content-language:to
 :references:from:in-reply-to:content-transfer-encoding;
 bh=1vJorUZm6V5KYPByl0PpXMy+l01D1Dawn6bFki3JxS8=;
 b=6C771GLKjR74gkowUyTakkj9Ew+p/ozrxVz2TW7TjJmlZ20kBU8mjwyKor8Km7H0+o
 8wDsYc2dBgStw0TQ1hCAYn9b6TG3GUU6MV+zlre8XlIGlAq8y93d90hje9lvQ6a7a2Aw
 Z/jkWIm7CQ0dfpUX6eSxiTvSL9r62y4DujV6ujizqutXWEbNdwdX7DpYD7BFzPW/4DPl
 3Xb/8SBu4nlZo9kex5C9XSWpZJF37PFgrEMpdMFKxwXx6xfzRKk+L7FVKp8TlAgQUycn
 s4ps1DjGUjJrcwRJQAI0jjr6w1EHVk97FYz8setC8qJpeyrTFIz9of4NkltzHNcSScDg
 KkDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:in-reply-to
 :content-transfer-encoding;
 bh=1vJorUZm6V5KYPByl0PpXMy+l01D1Dawn6bFki3JxS8=;
 b=4NP1tSyjMvHXcmm6jXIpsCL+du48ipETmpZLlAEVZphOcK7VlNkYeorwlpI/oHeWdJ
 HmMtbt9HDMVKXPVSzbhFVhT/YdObXSSm7l3oSQcgELR6cM8kxrkKDv2P15tkyXXIvs9E
 hkl0Nq4FemS+wLUplkuJaiQs3B42lVR4iQNlgJhEk8bGM03H8CeCojKdmGoz8xlXn3mX
 VBWYtmpaFc59DW+SAclEl7v+6uw34TF2D1JTRxf/MK1vwgIoEptayhcZp28VjYOMdE6K
 dRPFYbLOdWdaSV515yvb/B9wfNgsFYvhSW0rFZMRTczsLm81dwibnicpx1Tmh9NVUFhs
 xI9g==
X-Gm-Message-State: AOAM5321WBgn4qOJW/p0sIjPkWogKfUSKs02ObQrr9rFYeT5j8Hq6bF5
 D1yBFaLs7X0XURoB0I4GBVvee72FW3Igrg==
X-Google-Smtp-Source: ABdhPJzC7jas5gEaM6uuQxEDSXHGhW6Ju4HXAtuaM4C/FcvlMXDrzyj0Jw2s67hHJl/j2h0xcGZpbA==
X-Received: by 2002:a05:6808:1444:: with SMTP id
 x4mr10415828oiv.171.1642416882813; 
 Mon, 17 Jan 2022 02:54:42 -0800 (PST)
Received: from [192.168.0.11] (24-117-60-86.cpe.sparklight.net. [24.117.60.86])
 by smtp.gmail.com with ESMTPSA id s11sm960336otv.19.2022.01.17.02.54.41
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 17 Jan 2022 02:54:42 -0800 (PST)
Message-ID: <7262b906-ae64-6950-dbd8-696a40e64c2f@balousek.net>
Date: Mon, 17 Jan 2022 03:54:38 -0700
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH v2] http: parse HTTP headers case-insensitive
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>, Jamo <jamofer@gmail.com>
References: <20220117005439.407005-1-jamofer@gmail.com>
From: Stephen Balousek <stephen@balousek.net>
In-Reply-To: <20220117005439.407005-1-jamofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::231
 (failed)
Received-SPF: none client-ip=2607:f8b0:4864:20::231;
 envelope-from=stephen@balousek.net; helo=mail-oi1-x231.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, NICE_REPLY_A=-0.001, PDS_HP_HELO_NORDNS=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 17 Jan 2022 10:54:49 -0000

Hi Jamo,

I like seeing these improvements to HTTP handling. I made a bunch of 
comments below. Hopefully one or two of them are helpful.

- Steve

On 1/16/2022 5:54 PM, Jamo wrote:
> According to https://www.ietf.org/rfc/rfc2616.txt 4.2, header names
> shall be case insensitive and we are now forced to read headers like
> "Content-Length" capitalized.
>
> The problem with that is when a HTTP server responds with a
> "content-length" header in lowercase, GRUB gets stuck because HTTP
> module doesn't know the length of the transmission and the call never
> ends.
> ---
> v2:
>      compare header value ignoring lws
>      content-size value parsing should start after 'Content-Size:'
>      extract check header and its value in two functions
>
> First of all, thank you for helping me how to contribute sending
> patches through mail and with your suggestions.

As a newbie to the group myself, I have to soundly second this comment. 
The folks on this mailing list are super!

> I applied the suggestions you told about and I extracted that logic into two
> new static functions in order to increase code readability.
>
> I know that sizeof("inline string") would have better performance
> if I have done it inline but if I try to apply it inside the extracted function
> it will always return the size of the bigger const string passed to the
> function. I think that kind of optimization here it doesn't worth VS code
> readability, we are not going to deal with a large number of headers.
>
> I still not very sure about the naming of "is_header" and
> "is_header_value". And "is_header_value" is only valid when it is a header
> without multiple values. As far as I understand if we had headers with multiple
> values we should admit multi-line values starting with LWS, to have the header
> name more than once, to parse elements by commas...
>
> I think if we have to deal with that in the future the code could
> be refactored instead of doing it now.
>
> I have another doubt, I see that the project has some unit tests
> but the http module is all static functions. I've been doing
> these unit tests out of the project with the two new functions
> I added trying the possible cases succesfully.
>
> Should I adapt the code in order to be testable and include
> the tests that confirms my patch works?
>
> Thank you very much!
>
>   grub-core/net/http.c | 41 +++++++++++++++++++++++++++++++++++------
>   1 file changed, 35 insertions(+), 6 deletions(-)
>
> diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> index b616cf40b..aed40f536 100644
> --- a/grub-core/net/http.c
> +++ b/grub-core/net/http.c
> @@ -62,6 +62,37 @@ have_ahead (struct grub_file *file)
>     return ret;
>   }
>   
> +static int
> +is_header (char *ptr, const char* name)
You might want to return a pointer to the first character in the header 
value instead. That way, there would be no need to look for the ':' 
character in is_header_value().
> +{
> +  grub_size_t length = grub_strlen (name);
> +  return grub_strncasecmp (name, ptr, length) == 0 && ptr[length] == ':';
> +}
> +
> +static int
> +is_header_value (char *ptr, const char* value)
> +{
> +  char *ptr_start = ptr;
> +  char *ptr_end = ptr + strlen (ptr);
> +  grub_size_t value_length = strlen (value);
> +
> +  while(ptr_start && *ptr_start != ':')
> +    ptr_start++;
> +
> +  if (*ptr_start == ':')
> +    ptr_start++;
> +
> +  while (grub_isspace (*ptr_start))
> +    ptr_start++;
> +  while (grub_isspace (ptr_end[-1]))
> +    ptr_end--;
> +
> +  if (value_length != (grub_size_t)(ptr_end - ptr_start))
> +    return 0;
> +
> +  return strncasecmp (value, ptr_start, value_length) == 0;
> +}
> +
>   static grub_err_t
>   parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>   {
> @@ -130,18 +161,16 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>         data->first_line_recv = 1;
>         return GRUB_ERR_NONE;
>       }
> -  if (grub_memcmp (ptr, "Content-Length: ", sizeof ("Content-Length: ") - 1)
> -      == 0 && !data->size_recv)
> +  if (is_header (ptr, "Content-Length") && !data->size_recv)

You could use a MACRO() here to pass the string constant and its length 
to avoid the runtime length calculation in the is_header() function. I 
am not familiar with GRUB guidelines for using the C pre-compiler, but 
something like this might work:

#define STRING_AND_LENGTH(str) (str),(sizeof(str)-1)

and then

if (is_header (ptr,STRING_AND_LENGTH("Content-Length")) && !data->size_recv)

>       {
> -      ptr += sizeof ("Content-Length: ") - 1;
> +      ptr += sizeof ("Content-Length:") - 1;
>         file->size = grub_strtoull (ptr, (const char **)&ptr, 10);

Watch out here. This won't skip the white space between the header name 
and value. All of these are valid cases:

Content-length:123
Content-Length: 234
Content-Length:     678

As Daniel was nice enough to point out in my work on parsing integers, 
grub_stroull() usage can be tricky. Will that function correctly skip 
over white space here?

Also, what is the behavior if an invalid length like "Content-Length: 
WHATEVER" is present? Should the header be ignored, or should the HTTP 
request fail?

>         data->size_recv = 1;
>         return GRUB_ERR_NONE;
>       }
> -  if (grub_memcmp (ptr, "Transfer-Encoding: chunked",
> -		   sizeof ("Transfer-Encoding: chunked") - 1) == 0)
> +  if (is_header (ptr, "Transfer-Encoding"))
>       {
> -      data->chunked = 1;
> +      data->chunked = is_header_value (ptr, "chunked");
>         return GRUB_ERR_NONE;
>       }
>   

Have a great day!
- Steve


