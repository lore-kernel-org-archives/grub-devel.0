Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pW0Rl-0004tg-GY
	for mharc-grub-devel@gnu.org; Sat, 25 Feb 2023 14:43:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1pW0Rk-0004tW-Dt
 for grub-devel@gnu.org; Sat, 25 Feb 2023 14:43:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fmartine@redhat.com>)
 id 1pW0Ri-00010b-KM
 for grub-devel@gnu.org; Sat, 25 Feb 2023 14:43:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1677354181;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=CyqhvmabWMR1eMLailermWFJiZ+jHR03TIMXvO6ZwmI=;
 b=YPGf7Xv5CH+0hk8uiPzh+1RW/O2FNYweZpA2UYamEGUCmdj6JYiJHnSKnqD/Vwdgt+klrT
 7v7J3pdGdeSfpAaPP0xUIBU7D6Y8+KWNL9R6gnVixVPJ1c688vP+QAWXN2VaOywnY9avNs
 MOoFOgAUHGgpZdnFs1Hu6pIPkxtl774=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-540-u9vy5EJ-M4-VWeSIoUyEyw-1; Sat, 25 Feb 2023 14:41:39 -0500
X-MC-Unique: u9vy5EJ-M4-VWeSIoUyEyw-1
Received: by mail-wm1-f69.google.com with SMTP id
 h8-20020a05600c314800b003e10bfcd160so1101321wmo.6
 for <grub-devel@gnu.org>; Sat, 25 Feb 2023 11:41:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=mime-version:message-id:date:references:in-reply-to:subject:cc:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=CyqhvmabWMR1eMLailermWFJiZ+jHR03TIMXvO6ZwmI=;
 b=haErQ78eqmDMP/NcqLMuEzz87TrTeii/VskV8GfFUoJaotTyhsAsk/hiX463+XJ1zQ
 IptE6yxlVLC8dOW0ZrOhONkkuMyDpQ9oQq4YlrxHAJZWhvr2kxdBdml89hLkTDfzWtPx
 CTp/eaAtpb6hOjcIBTs1PHD6Jr4vSpxXfna8ve/a+3fTuDj/fN0D/yG3RmxNS6pPJJD6
 gXrK9mQYy+JgdVAZXJD8e5v7pQ7SUKoY7aNDGZWI0DvhPDEGLVrxYVkwJZczN00eL/1p
 +OcAcjlkDY1dCS1Wzw3+aabO2RCPXysMpH1VAy6iXCkiQ+wQYAFGX1t0hUoes0TPQM62
 7QZg==
X-Gm-Message-State: AO0yUKUBD3jJbU0EKuw+24Sdy5cVzOoG4H7ycMp/AZ26cqsOBhSlL+uT
 E+iix+bPgZHRegLZ98BL9URxHuN2oPUw31EdV9tQgK3s6RhAZVTIltRiVD00UWN+C8SSClW00PX
 iYOlCoHMdkGxQai9W
X-Received: by 2002:a5d:6502:0:b0:2c5:fb6d:33e5 with SMTP id
 x2-20020a5d6502000000b002c5fb6d33e5mr16471862wru.0.1677354098412; 
 Sat, 25 Feb 2023 11:41:38 -0800 (PST)
X-Google-Smtp-Source: AK7set+NUF/NmSdZyyEqT4cltTaBS+y1YruuEQdo1gRU9LdpTVnYd7IPtadZXxxDKIs/rK8rqKQO3A==
X-Received: by 2002:a5d:6502:0:b0:2c5:fb6d:33e5 with SMTP id
 x2-20020a5d6502000000b002c5fb6d33e5mr16471854wru.0.1677354098084; 
 Sat, 25 Feb 2023 11:41:38 -0800 (PST)
Received: from localhost (205.pool92-176-231.dynamic.orange.es.
 [92.176.231.205]) by smtp.gmail.com with ESMTPSA id
 k11-20020a5d524b000000b002c573a6216fsm2489801wrc.37.2023.02.25.11.41.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 25 Feb 2023 11:41:37 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Oliver Steffen <osteffen@redhat.com>, grub-devel@gnu.org
Cc: kraxel@redhat.com, Oliver Steffen <osteffen@redhat.com>
Subject: Re: [PATCH v2 4/7] util/grub.d: activate bli module on EFI
In-Reply-To: <20230220185630.1404033-5-osteffen@redhat.com>
References: <20230220185630.1404033-1-osteffen@redhat.com>
 <20230220185630.1404033-5-osteffen@redhat.com>
Date: Sat, 25 Feb 2023 20:41:36 +0100
Message-ID: <87fsatlehb.fsf@minerva.mail-host-address-is-not-set>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain
Received-SPF: pass client-ip=170.10.129.124; envelope-from=fmartine@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 25 Feb 2023 19:43:04 -0000

Oliver Steffen <osteffen@redhat.com> writes:

Hello Oliver,

> Add a new configuration drop-in file that loads the
> boot-loader-interface (bli) module and runs the command in case we are
> booting on  the EFI platform.
>
> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> ---

[...]

> +
> +cat << EOF
> +if [ "\$grub_platform" = "efi" ]; then
> +  insmod boot-loader-interface
> +  boot-loader-interface
> +fi

Just a drop by comment, you renamed in v2 the module and command to
"bli", so this snippet won't work anymore. I also noticed that you
missed to update the module and command name in some commit messages
as well.

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat


