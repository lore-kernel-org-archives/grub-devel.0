Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPPOa-00078T-31
	for mharc-grub-devel@gnu.org; Sat, 20 Aug 2022 10:24:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58564)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1oPPOY-00077H-6k
 for grub-devel@gnu.org; Sat, 20 Aug 2022 10:24:14 -0400
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636]:46762)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dja@axtens.net>) id 1oPPOS-0004ML-NN
 for grub-devel@gnu.org; Sat, 20 Aug 2022 10:24:13 -0400
Received: by mail-pl1-x636.google.com with SMTP id jm11so6324937plb.13
 for <grub-devel@gnu.org>; Sat, 20 Aug 2022 07:23:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axtens.net; s=google;
 h=mime-version:message-id:date:references:in-reply-to:subject:to:from
 :from:to:cc; bh=yPCFnXLY3MQ4/1vaLkFbOuKhsYMeyNtERcWsgA8kIbw=;
 b=fR2zV/4pQc3Ed3LmFp4gWw2F4H1rl9RAJKB0aFhpwd6q9Lpck238bCJnCp4IU+yqQx
 yjTOiinbVSJotuL1hbGbD6ovRRcAgFumZPOXMxeFL6SYYfka3zKzGKtPP+h/qaRmKb+5
 Z8R9C4kO19B99jvaG4qeQ2Ezx7JPoBH1DpTf4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=mime-version:message-id:date:references:in-reply-to:subject:to:from
 :x-gm-message-state:from:to:cc;
 bh=yPCFnXLY3MQ4/1vaLkFbOuKhsYMeyNtERcWsgA8kIbw=;
 b=YclomJPp93tQFJwptewKT3RhUytyp0mBbN0s11SCcimjM6kr0NVN+tcruSg0sm1M28
 2RqlJbGrhG8zuD5WTCss3HCxMlMeiyDQAC6c7kjeY6FJ5zb85Fnqefz4UJjiR0wWK9nw
 ba5y3K0Tn8pocCW5RwrDX/IVVpVWsSeVTm4XsB1tYddtHzecZHvoNAMI2gW7xIQnpho4
 vYdU8mMx0tOUlMKNe0sqe01jyDDUhw5fzsA+w25lArHyy60NFBXzw/36SIfPa49Q14HX
 mKnfOVj3yOIXtm+6SQx8LhY4+dodC6ZjA6KrUIimBjsNk9Kjf/EiEQY7TKvDANVhrVV3
 gyuw==
X-Gm-Message-State: ACgBeo2J2JBvPTpWq1gJGYH5j3PPcjgYUZwe73pfbM/VFLy+x6tNuKxS
 Fq7IJPmhBPAe7WSsfngWgshW2Q==
X-Google-Smtp-Source: AA6agR7OEalDT+Ypr0/IrZPis5rTnFFTgHdkNkiNRx1EFc1sOctqYawi0D4vH9t4WLdjx/cHsk42MQ==
X-Received: by 2002:a17:903:120d:b0:171:4fa0:7b4a with SMTP id
 l13-20020a170903120d00b001714fa07b4amr12025297plh.45.1661005431626; 
 Sat, 20 Aug 2022 07:23:51 -0700 (PDT)
Received: from localhost ([2001:4479:e300:5b00:c85d:e7b9:8f13:8764])
 by smtp.gmail.com with ESMTPSA id
 h196-20020a6283cd000000b005367043e163sm153357pfe.28.2022.08.20.07.23.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 20 Aug 2022 07:23:51 -0700 (PDT)
From: Daniel Axtens <dja@axtens.net>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Remove HFS support
In-Reply-To: <CAEaD8JMDfjkm=WDoBN-nGjhkw8edKv91sS9_w370MSZr-bCDpg@mail.gmail.com>
References: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
 <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
 <CAEaD8JMDfjkm=WDoBN-nGjhkw8edKv91sS9_w370MSZr-bCDpg@mail.gmail.com>
Date: Sun, 21 Aug 2022 00:23:48 +1000
Message-ID: <87sflrngcr.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=dja@axtens.net; helo=mail-pl1-x636.google.com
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
X-List-Received-Date: Sat, 20 Aug 2022 14:24:14 -0000

"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> writes:

> No go from me either. Older macs may not be able to read HFS+ /boot. Also
> HFS+ presents couple of problems the biggest one is that in case of sudden
> reboot HFS+ often needs to be mounted by OSX or cleaning dirty flag
> manually before it becomes writeable.

I don't understand what you mean about the HFS+ dirtying issue. Aren't
grub's accesses to the file-system read-only anyway?

I'd really genuinely like to know how old a mac has to be not to support
booting from HFS+, a filesystem that came out around 1998, ~24 years
ago. I'd also like to know what use people have for running modern grub
on a machine that old.

Kind regards,
Daniel


