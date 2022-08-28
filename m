Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oSOJY-00033v-Ix
	for mharc-grub-devel@gnu.org; Sun, 28 Aug 2022 15:51:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49260)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oSOJS-00032R-JC
 for grub-devel@gnu.org; Sun, 28 Aug 2022 15:51:18 -0400
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b]:44889)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oSOJQ-0005Y6-H1
 for grub-devel@gnu.org; Sun, 28 Aug 2022 15:51:18 -0400
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-11eab59db71so4428243fac.11
 for <grub-devel@gnu.org>; Sun, 28 Aug 2022 12:51:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=N0v1IJv248Nvaj9XWvEZ8uL+/JIFI7f0rOvJAbTAtuo=;
 b=Xo1s1xsQLUTz2jlQVCJtz4Eg/7MWJu+Ic/5OqOB3BZx8enBdqPTLYZ42WPdzmNOC54
 g1YXfmE3Bv47zEHYrugA53BvOioe5A5/gOk4Ox5hwW+v76zNlRH5+1s1KPSF8hkog4lF
 inBvJ9iPmh1FCEI7M7Utt+jkwJ2YbHdpB/YkkdauaMMd8VhPixgvMmlNrHIQfN0vU7Si
 dtwiJYCzhrQ9zUAXaopd4MftGQNuKvFCaUuT8t42rGOQP1ZW3CgjaCTS5JSaYxtwNQEK
 NwT+FduDtWclyKOCdomMB0hzUqWwePFyhIKA8erE5HsMUBGkDXf8tgNQZLVP0DRvcPUX
 zNlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=N0v1IJv248Nvaj9XWvEZ8uL+/JIFI7f0rOvJAbTAtuo=;
 b=P3J/Wrr5pm6dwLa5SfNcy+Ol7gUd8CMoXMEyFCZ0FFE6j7gAWsckogeFa4rkHOVvAc
 jQcHgVh4jRthEU7+8Rn+mmY1TSkMX0JtHfY8LbvyJWco7X9HK6zwcAPhsYeuBNMS2FoG
 XhdeJzx1ktm7WX2vnIPsRVjMrz+PYTQPuys0mV0yo8sFYuQuUudK1yqTF/yDQ/ILt5TK
 N53POQu33TURRO315s66j/8xbqKMx0AJnodo2HF2V/3wdMuA4UGHRWD2jjWB53nhT6zG
 cuk4/nt41St/psOTxBjyGOLqidOab+JWhiRE+gMji+nH6eH+fp5z0pEIN2csRh4rKUoR
 N8qQ==
X-Gm-Message-State: ACgBeo1pfwbbgSarSC8Dmb2FrPgMMx4tUCpDF665aM6kdulXdmMVwKBw
 V2Yo60chrSyuAaqZQsiEqs2NMA==
X-Google-Smtp-Source: AA6agR6v12Zu6rx3JGh6hPKHAWtqnP2/2JQnA1L3bpmJJzKNYR/xEGRiQURUBFO5WsxDY3AJt/9S+w==
X-Received: by 2002:a05:6870:c143:b0:11e:10fa:33b with SMTP id
 g3-20020a056870c14300b0011e10fa033bmr6662659oad.276.1661716274025; 
 Sun, 28 Aug 2022 12:51:14 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 c38-20020a05683034a600b0063715f7eef8sm4465083otu.38.2022.08.28.12.51.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 28 Aug 2022 12:51:13 -0700 (PDT)
Date: Sun, 28 Aug 2022 14:51:09 -0500
From: Glenn Washburn <development@efficientek.com>
To: Renaud =?UTF-8?B?TcOpdHJpY2g=?= <rmetrich@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: efi: new 'connectefi' command
Message-ID: <20220828145109.20ed3087@crass-HP-ZBook-15-G2>
In-Reply-To: <20220215130522.88835-1-rmetrich@redhat.com>
References: <20220215130522.88835-1-rmetrich@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2001:4860:4864:20::2b;
 envelope-from=development@efficientek.com; helo=mail-oa1-x2b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 28 Aug 2022 19:51:18 -0000

On Tue, 15 Feb 2022 14:05:20 +0100
Renaud M=C3=A9trich <rmetrich@redhat.com> wrote:

> This set of patches fixes a memory leak in 'lsefi' command and
> introduces a new 'connectefi pciroot|scsi' command which recursively
> connects the corresponding EFI handles.

I think both of these patches would be great to get in before the
upcoming feature freeze. Is there interest in updating them to get them
worthy of inclusion?

Glenn

> This is required on VMWare with efi.quickBoot enabled when chainloading
> to grub on the harddisk from a network boot, otherwise none of the hard
> disks are found (and sometimes the hard disk is found but not the
> underneath partitions).
>=20
> This is closely related to the following patchset:
> [PATCH v3 1/2] search: fixed bug stopping iteration when --no-floppy is u=
sed
> [PATCH v3 2/2] search: new --efidisk-only option on EFI systems
>=20
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

