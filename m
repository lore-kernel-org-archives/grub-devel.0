Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nqx7Q-00032w-68
	for mharc-grub-devel@gnu.org; Tue, 17 May 2022 09:20:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36112)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nqx7H-00031I-NY
 for grub-devel@gnu.org; Tue, 17 May 2022 09:20:00 -0400
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435]:36704)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nqx7E-00037T-Md
 for grub-devel@gnu.org; Tue, 17 May 2022 09:19:58 -0400
Received: by mail-pf1-x435.google.com with SMTP id 204so16872608pfx.3
 for <grub-devel@gnu.org>; Tue, 17 May 2022 06:19:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:in-reply-to:references:date:message-id
 :mime-version; bh=umeJmd+wmF6Ft/stNDaluNQKs0yVVrHQ4Ws2H+rPeD0=;
 b=UXmetpBCauMrd7V324hNtFcf6BwYbGufeRTIFOgNTZd9Ig4Bt6FtKMv4QaFgC8nVFy
 34U0Ap7oNCoEgDuRCaBxI+BXj19scF/xe12mWDYOBfCFuIrtP2C9hxQdQBNN90GbozPk
 N/KnEUuBsA5CSR84so3hdCML44mXDjBxsfYsA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=umeJmd+wmF6Ft/stNDaluNQKs0yVVrHQ4Ws2H+rPeD0=;
 b=sIxGbBftcY11V7W9fjG6eFbIY8ZiUODuZ044CdJ3aL/MRyq7C03nw7Nsp0QQ1HY8bd
 a0umiLiFe/6ov/Oa4no4dJvhBzsPHIDRub92rkaT/DsWLzwvUkezglpPDWN+o6R7z5v2
 v680mp7Okx1sdZOYt1T45Df+kTZR9ftd/KE6ouUWDE7I0H3FszJ9PT4J1iAGu7t+8bts
 tpQVgIT08nloGEBwJ9O3GsAY3yEQYWzYouEKP/eXEL6ZY01cVsNcYleeW4Kgrq8TWfKs
 oW7GV4l9QnIHdZqIhGxEczhP5KT/fNpBqyY4RHzuChNu/eGf677/2JAF848KGtPzSN0o
 Kz+Q==
X-Gm-Message-State: AOAM532Yk3P7h5JP90ORGfd53Ig4t4HRKlzAbAsfhyT7fQAj7i/5i3hL
 ueyt0PjY7c0GSmaXkFqENh8ziTq73WOShA==
X-Google-Smtp-Source: ABdhPJwdTGuI9dPEzRxvNTqJtyUnAKvhrWf6uS9CzRkB05rAh6itq5TPb3ON3pwHyXMbkUHg/f/NVQ==
X-Received: by 2002:a63:2324:0:b0:3c6:a80e:50a9 with SMTP id
 j36-20020a632324000000b003c6a80e50a9mr19407392pgj.169.1652793593093; 
 Tue, 17 May 2022 06:19:53 -0700 (PDT)
Received: from localhost ([2001:4479:e300:5b00:70a9:4d53:74b4:654d])
 by smtp.gmail.com with ESMTPSA id
 v12-20020a1709029a0c00b0015e8d4eb242sm9003154plp.140.2022.05.17.06.19.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 May 2022 06:19:52 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: Michael Chang via Grub-devel <grub-devel@gnu.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Michal =?utf-8?Q?Such=C3=A1nek?=
 <msuchanek@suse.de>, rashmica.g@gmail.com, alastair@d-silva.org,
 nayna@linux.ibm.com, sudhakar@linux.ibm.com, Javier Martinez Canillas
 <javierm@redhat.com>
Subject: Re: [PATCH v3 15/19] appended signatures: parse PKCS#7 signedData and
 X.509 certificates
In-Reply-To: <20220422032148.GA4794@mazu>
References: <20220421074714.1561049-1-dja@axtens.net>
 <20220421074714.1561049-16-dja@axtens.net>
 <20220421075750.GV163591@kunlun.suse.cz>
 <875yn2eko6.fsf@dja-thinkpad.axtens.net> <20220422032148.GA4794@mazu>
Date: Tue, 17 May 2022 23:19:44 +1000
Message-ID: <87h75o8ff3.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=dja@axtens.net; helo=mail-pf1-x435.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 17 May 2022 13:20:02 -0000

Hi Michael,

apologies for the delay, I've left IBM and am taking a while to get back
on my feet.

> On Thu, Apr 21, 2022 at 09:32:41PM +1000, Daniel Axtens wrote:
>> Hi,
>> 
>> >> This code allows us to parse:
>> >> 
>> >>  - PKCS#7 signedData messages. Only a single signerInfo is supported,
>> >>    which is all that the Linux sign-file utility supports creating
>> >>    out-of-the-box. Only RSA, SHA-256 and SHA-512 are supported.
>> >>    Any certificate embedded in the PKCS#7 message will be ignored.
>> >> 
>> >>  - X.509 certificates: at least enough to verify the signatures on the
>> >>    PKCS#7 messages. We expect that the certificates embedded in grub will
>> >>    be leaf certificates, not CA certificates. The parser enforces this.
>> >
>> > Doesn't grub support CA certificates for EFI?
>> >
>> For EFI, the verification isn't done by grub, it's done by either the
>> shim or by firmware. They do - per the spec - support certificate
>> chaining. So you could validly put a CA cert into db or MokList and have
>> a signature on an Authenticode signature chain back to that.
>> 
>> > Why limit to leaf certificates here?
>> 
>> Conventionally, appended signatures don't include embedded certificates
>> whereas Authenticode signatures do. There's nothing stopping you putting
>> one into the PKCS#7 message for an appended signature - it's just not
>> the way they are used on kernel modules or kernel binaries. So if
>> there's not an embedded certificate that can chain back to a CA
>> certificate, grub has to have access to the leaf certificate.
>> 
>> > If this is technical limitation of the code in question could you fail
>> > the build when CA certificate is used rather than crashing the
>> > bootloader when it boots?
>> 
>> I guess. I think IBM has been reasonably open in saying that static key
>> secure boot is not the end of the road for Power, so we expect that
>> ultimately keys could be loaded from somewhere other than the binary
>> like firmware storage. So even if we added this check in grub-mkimage,
>> we'd still need to keep it at runtime as well.
>> 
>> >>  - X.509 certificates support the Extended Key Usage extension and handle
>> >>    it by verifying that the certificate has a single purpose, that is code
>> >                                                 ^^^^^^^^^^^^^^
>> > This should be updated I suppose.
>> 
>> So this is - surprisingly - still accurate! We still only support 1
>> _Extended_ Key Usage. The change that we made as a result of SUSE's bug
>
> It is unclear to me OpenFirmware enforces such restriction as well ? My
> understanding is that the (single purpose) restriction is lifed in
> firmware becuase it happily accepts our cert and boots SUSE signed grub
> in secure boot without complaining Key Usage. If so I wonder why it is
> necessary for having the stricter check in grub ?

I suppose it depends on the particular OpenFirmware implementation. You
would have to ask IBM via official channels what restrictions the
proprietary firmware imposes. The SLOF prototype probably imposes no
restrictions because it was thrown together very very quickly as a proof
of concept and development tool.

I do still want to tease out (or repeat ad nauseum) the difference
between Key Usage and Extended Key Usage. The original code permitted a
Key Usage of only Digitial Signature and no critical Extended Key
Usages. Subsequent versions, such as this one, support multiple Key
Usages, so long as the Digital Signature Usage is present, and either
zero or one Extended Key Usage sections, which permit only the Code
Signing EKU.

AIUI/IIRC, SUSE OBS keys have Digital Signature and another Key Usage
set - which was where we ran into issues with your keys.

>> report was to support additional regular, non-extended key
>> usages. Here's the change broken out:
>
> Would this change be used next version ?
>

The next proprietary firmware version, or the next revision of this
series? I don't have any insights into the future firmware
development. For grub, that change is part of this v3 series already.

Kind regards,
Daniel

> Thanks,
> Michael
>
>> 
>> commit 6056d5fc59907c486309c401135757f00ebf7760
>> Author: Daniel Axtens <dja@axtens.net>
>> Date:   Tue Nov 30 15:00:57 2021 +1100
>> 
>>     x509: allow Digitial Signature plus other Key Usages
>>     
>>     Currently the x509 certificate parser for appended signature
>>     verification requires that the certificate have the Digitial Signature
>>     key usage and _only_ the Digitial Signature use. This is overly strict
>>     and becomes policy enforcement rather than a security property.
>>     
>>     Require that the Digitial Signature usage is present, but do not
>>     require that it is the only usage present.
>>     
>>     Reported-by: Michal Suchanek <msuchanek@suse.com>
>>     Signed-off-by: Daniel Axtens <dja@axtens.net>
>> 
>> diff --git a/grub-core/commands/appendedsig/x509.c b/grub-core/commands/appendedsig/x509.c
>> index 70480aa73c9d..6ae985b30ff8 100644
>> --- a/grub-core/commands/appendedsig/x509.c
>> +++ b/grub-core/commands/appendedsig/x509.c
>> @@ -547,7 +547,7 @@ cleanup:
>>  
>>  /*
>>   * Verify the Key Usage extension.
>> - * We only permit the Digital signature usage.
>> + * We require the Digital signature usage.
>>   */
>>  static grub_err_t
>>  verify_key_usage (grub_uint8_t *value, int value_size)
>> @@ -586,10 +586,10 @@ verify_key_usage (grub_uint8_t *value, int value_size)
>>        goto cleanup;
>>      }
>>  
>> -  if (usage != digitalSignatureUsage)
>> +  if (!(usage & digitalSignatureUsage))
>>      {
>>        err =
>> -	grub_error (GRUB_ERR_BAD_FILE_TYPE, "Unexpected Key Usage value: %x",
>> +	grub_error (GRUB_ERR_BAD_FILE_TYPE, "Key Usage (0x%x) missing Digital Signature usage",
>>  		    usage);
>>        goto cleanup;
>>      }
>> 
>> Kind regards,
>> Daniel
>> 
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

