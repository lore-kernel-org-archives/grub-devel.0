Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k16i7-0004bJ-47
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2020 07:26:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34050)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob.kroon@gmail.com>)
 id 1k16i5-0004Wo-4U
 for grub-devel@gnu.org; Thu, 30 Jul 2020 07:26:53 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:40088)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jacob.kroon@gmail.com>)
 id 1k16i2-00059F-5C
 for grub-devel@gnu.org; Thu, 30 Jul 2020 07:26:52 -0400
Received: by mail-ed1-x544.google.com with SMTP id a14so2693065edx.7
 for <grub-devel@gnu.org>; Thu, 30 Jul 2020 04:26:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=subject:from:to:references:message-id:date:user-agent:mime-version
 :in-reply-to:content-language:content-transfer-encoding;
 bh=qj94ngsCX9ouOV1y6IM26iFTdUr19brNI+7Js7pMnP8=;
 b=bGTNAUrjET7eqo8MmcKiTnLkZNaKQHrQEu0oTo6GNDEymojPlv0pfjLiG4BI5LOl1I
 g52CKOnvlSug57FAOxSLzcblHNJF0anSMqszDDwEgDsFId8GxuSx0bK49Im9KiBCSh34
 BlXtgCd/TAuFoZk7VWMX5wZganDGHNaS+7eOX+czGcllX/NVq7aSRbCj+0C2avYtSHCc
 Bm/bIhY1VUbVgVwrtQDP681yChSrdGl7j4bRVaqrswcbDj5q7AHDpJK2WlCBgYNg6jxJ
 r2ZQrFoG37Y8wBy7IVtTN+gWeWvE4CKUzic6QneL9+LDfsrG6Ii2PL5JPeJVulDANNTP
 cKCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:from:to:references:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=qj94ngsCX9ouOV1y6IM26iFTdUr19brNI+7Js7pMnP8=;
 b=lT9PGxcJC8ARDLswyKQUboDjZd5K1I9PDCeUC6fyhOyuN34hJNG11IN30/zWllDwK/
 E8boM6Fz7E4XlfrL0lRgIJHYcsNcAMsRPeXxtt8k6O9pyS00ugIU7xbiopjX1OlJCoOY
 JhbcTzjEdoEMMLmrLZdX+MAIUUHBjGCF5zX5epzdDQQMqGNKfzon68xXhrTVfk9Kboi+
 oJM5H9gH9N2RC8ZfVttWtGPq1DBgmybXo1QEhj99zMfA297JYsIv/aiJ7lkjCwG/fBio
 sJUcAKh2Ow6IJlRGp44eXMNYIP8aAF1azEj8AH60su3WSTusaUVQPdTDc4tGYWb/kbtD
 LwRg==
X-Gm-Message-State: AOAM5312FtZ555ogzO1o9a+IclYnRp4kYZCoi51cl63fS9fWDE985/YW
 vRF0nG29wufettYPGOv63Pj0RKI0
X-Google-Smtp-Source: ABdhPJx4tx8g9zmn4rNiKx4koDLQ86zcFoB2bpLu7T/UrciPjFSiSM/M3Ep/vUCZqh7cQ9yVxsoTqg==
X-Received: by 2002:a05:6402:1d93:: with SMTP id
 dk19mr2119995edb.382.1596108407149; 
 Thu, 30 Jul 2020 04:26:47 -0700 (PDT)
Received: from localhost.localdomain (37-247-29-68.customers.ownit.se.
 [37.247.29.68])
 by smtp.gmail.com with ESMTPSA id m5sm5641653edr.59.2020.07.30.04.26.40
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 30 Jul 2020 04:26:41 -0700 (PDT)
Subject: Re: [PATCH] Makefile.util.def: Remove unused define GRUB_PKGLIBDIR
From: Jacob Kroon <jacob.kroon@gmail.com>
To: grub-devel@gnu.org
References: <20200620130143.3629-1-jacob.kroon@gmail.com>
Message-ID: <c71437e5-6665-3595-f665-1e739c1f28a3@gmail.com>
Date: Thu, 30 Jul 2020 13:26:40 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.10.0
MIME-Version: 1.0
In-Reply-To: <20200620130143.3629-1-jacob.kroon@gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::544;
 envelope-from=jacob.kroon@gmail.com; helo=mail-ed1-x544.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 30 Jul 2020 11:26:53 -0000

On 6/20/20 3:01 PM, Jacob Kroon wrote:
> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> ---
>   Makefile.util.def | 1 -
>   1 file changed, 1 deletion(-)
> 
> diff --git a/Makefile.util.def b/Makefile.util.def
> index d9e2bd84d..f8b356cc1 100644
> --- a/Makefile.util.def
> +++ b/Makefile.util.def
> @@ -203,7 +203,6 @@ program = {
>     ldadd = grub-core/lib/gnulib/libgnu.a;
>     ldadd = '$(LIBLZMA)';
>     ldadd = '$(LIBINTL) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR) $(LIBGEOM)';
> -  cppflags = '-DGRUB_PKGLIBDIR=\"$(pkglibdir)\"';
>   };
>   
>   program = {
> 

ping ? comments ?

/Jacob

