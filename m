Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nhR2I-00018r-IB
	for mharc-grub-devel@gnu.org; Thu, 21 Apr 2022 03:15:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:59466)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhR2E-000165-P4
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:15:28 -0400
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f]:35767)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1nhR29-0004ln-Bo
 for grub-devel@gnu.org; Thu, 21 Apr 2022 03:15:26 -0400
Received: by mail-pl1-x62f.google.com with SMTP id b7so4034844plh.2
 for <grub-devel@gnu.org>; Thu, 21 Apr 2022 00:15:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=from:to:cc:subject:in-reply-to:references:date:message-id
 :mime-version; bh=SQMZl+csxCJ4XxWprZIAgWCjI9SDs/Aijhv8P0hHOv4=;
 b=DyUknNouI94HIe9Pk4FAyOYVG/O5NGD6ohOpenS5VCqPa3NfGb/mMZABwGgPduacrU
 kWhsVh650XA9nduCdiW8VD8Otxx578sdKGBbvyyNsLKuigGu5zcgk5Arv9DXyJQe9PZl
 1Ni8wSbpzdJxkMHzbJQO77Uu4s6/aYZtzx/fc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:in-reply-to:references:date
 :message-id:mime-version;
 bh=SQMZl+csxCJ4XxWprZIAgWCjI9SDs/Aijhv8P0hHOv4=;
 b=pHrJBqD2P32dqKN94OfV1jK8WiLKSB7tFPKY5kEMtyXgx21BkUK9uQoi3VErdj2aJD
 oTJowjhyfCTP85rr7vryh8oT/1XScDCRNi1mFWz+x/MsV6/onUGB8yxZtnLf/UjM55fT
 OpIv4BdwOEDTrBcGACEN03O6eHvRKMcgkaL9Ws1AIODCkLPzxK75hVRKnNhx8KT8seW7
 +b3OZGiKSx/m7ePa9OWoOP09Uefiegb32CM5VZ0zr/vxcijrPHEVjVurb0f7qYHtNJfk
 RZNJWyoOo1yBlxNM31PWSw6q+CXerRTr9kKCd2K3QywootnRqRuBVLDso0/sa0s+syLD
 eTEA==
X-Gm-Message-State: AOAM532aOUW01Hm0l15uNsOiqxj9bcZQj/ixcHn15DWrju58S1xjjhAw
 gPLBigZ8/o1BYvR1Gek8OIW0lA==
X-Google-Smtp-Source: ABdhPJwzn0GfxoSdAuzQ/fxPSb8RbBpRhXUGfcjIM0ZoyAnjd/+0d7NNlkqhGVd7ZaQJbR2uPqIZlg==
X-Received: by 2002:a17:90b:1044:b0:1cd:2d00:9d23 with SMTP id
 gq4-20020a17090b104400b001cd2d009d23mr8812291pjb.124.1650525319997; 
 Thu, 21 Apr 2022 00:15:19 -0700 (PDT)
Received: from localhost ([2001:4479:e000:e400:4260:be14:52a8:8c94])
 by smtp.gmail.com with ESMTPSA id
 p42-20020a056a0026ea00b0050ab776f6a2sm6003757pfw.103.2022.04.21.00.15.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 21 Apr 2022 00:15:19 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: Stefan Berger <stefanb@linux.ibm.com>, The development of GNU GRUB
 <grub-devel@gnu.org>
Cc: rashmica.g@gmail.com, alastair@d-silva.org, nayna@linux.ibm.com
Subject: Re: [PATCH v2 21/22] appended signatures: documentation
In-Reply-To: <a38659f4-d8f8-50a4-a943-99546157dd4b@linux.ibm.com>
References: <20210630084031.2663622-1-dja@axtens.net>
 <20210630084031.2663622-22-dja@axtens.net>
 <a38659f4-d8f8-50a4-a943-99546157dd4b@linux.ibm.com>
Date: Thu, 21 Apr 2022 17:15:17 +1000
Message-ID: <878rryewl6.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=dja@axtens.net; helo=mail-pl1-x62f.google.com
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
X-List-Received-Date: Thu, 21 Apr 2022 07:15:28 -0000


>> +@example
>> +~Module signature appended~\n
>> +@end example
>> +
>> +where @code{\n} represents the carriage-return character, @code{0x0a}.
>
>
> \n is 0xa but it's called line-feed.

D'oh, you're completely right, of course. Fixed.

>> +
>> +To enable appended signature verification, load the appendedsig module and an
>> +x509 certificate for verification. Building the appendedsig module into the
>> +core grub image is recommended.
>> +
>> +Certificates can be managed at boot time using the @pxref{trust_certificate},
>> +@pxref{distrust_certificate} and @pxref{list_certificates} commands.
>> +Certificates can also be built in to the core image using the @code{--x509}
>> +parameter to @command{grub-install} or @command{grub-mkimage}.
>> +
>> +A file can be explictly verified using the @pxref{verify_appended} command.
>> +
>> +Only signatures made with the SHA-256 or SHA-512 hash algorithm are supported,
>> +and only RSA signatures are supported.
>> +
>> +A file can be signed with the @command{sign-file} utility supplied with the
>> +Linux kernel source. For example, if you have @code{signing.key} as the private
>> +key and @code{certificate.der} as the x509 certificate containing the public key:
>> +
>> +@example
>> +sign-file SHA256 signing.key certificate.der vmlinux vmlinux.signed
>> +@end example
>> +
>> +Enforcement of signature verification is controlled by the
>> +@code{check_appended_signatures} variable. Verification will only take place
>> +when files are loaded if the variable is set to @code{enforce}. If a
>> +certificate is built into the grub core image with the @code{--x509} parameter,
>> +the variable will be automatically set to @code{enforce} when the appendedsig
>> +module is loaded.
>> +
>> +Unlike GPG-style signatures, not all files loaded by GRUB are required to be
>> +signed. Once verification is turned on, the following file types must carry
>> +appended signatures:
>> +
>> +@enumerate
>> +@item Linux, Multiboot, BSD, XNU and Plan9 kernels
>> +@item Grub modules, except those built in to the core image
>> +@item Any new certificate files to be trusted
>> +@end enumerate
>> +
>> +ACPI tables and Device Tree images will not be checked for appended signatures
>> +but must be verified by another mechanism such as GPG-style signatures before
>> +they will be loaded.
>> +
>> +No attempt is made to validate any other file type. In particular,
>> +chain-loaded binaries are not verified - if your platform supports
>> +chain-loading and this cannot be disabled, consider an alternative secure
>> +boot mechanism.
>> +
>> +As with GPG-style appended signatures, signature checking does @strong{not}
>> +stop an attacker with console access from dropping manually to the GRUB
>> +console and executing:
>> +
>> +@example
>> +set check_appended_signatures=no
>> +@end example
>> +
>> +Refer to the section on password-protecting GRUB (@pxref{Authentication
>> +and authorisation}) for more information on preventing this.
>> +
>> +Additionally, special care must be taken around the @command{loadenv} command,
>> +which can be used to turn off @code{check_appended_signature}.
>> +
>>   @node UEFI secure boot and shim
>>   @section UEFI secure boot and shim support
>>   
>
>
> With this nit fixed: Reviewed-by: Stefan Berger <stefanb@linux.ibm.com>

Thanks!

Kind regards,
Daniel Axtens

