Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jelvI-0005H7-90
	for mharc-grub-devel@gnu.org; Fri, 29 May 2020 16:48:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40890)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luto@amacapital.net>)
 id 1jeiXx-0006WC-6c
 for grub-devel@gnu.org; Fri, 29 May 2020 13:11:53 -0400
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633]:45251)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luto@amacapital.net>)
 id 1jeiXw-00078z-5D
 for grub-devel@gnu.org; Fri, 29 May 2020 13:11:52 -0400
Received: by mail-pl1-x633.google.com with SMTP id y11so1378114plt.12
 for <grub-devel@gnu.org>; Fri, 29 May 2020 10:11:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amacapital-net.20150623.gappssmtp.com; s=20150623;
 h=content-transfer-encoding:from:mime-version:subject:date:message-id
 :references:cc:in-reply-to:to;
 bh=nGp/+75iqlq3uduDZuD3kTDOrfn+KoznVQbzyWd/W0o=;
 b=Iz5G/NbYnESBfEH6EWdVjujs8eFUmFP+RhrFVUnFccpnXv4Fa/BMMly6nTeGCYKQNz
 C8wEVN7Kny21GRz8hF5Q3DYntTnHnUP4Bb6E83XcTorLX6s0lCKByUnCXxHn0Qt87hIL
 a0Z3Hue9PxXFyB8S7an2uFhZkyhX47Ewf9Ct5tsdtdhtUH/nsbizxhYF19tREa6fIVtT
 PpeK7rJJcszGtoMaiZGWrzO1cp53RsPAYS3GNy93jxWxzsXT1QDnoq9MV/++bGm12YKg
 NEwfwlYSkboqITa2pkQa+0WBMg4DtDLrqQhTq2xfBYHBfSCvwkzHMejnXMDnUP6al0IK
 Eq+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:content-transfer-encoding:from:mime-version
 :subject:date:message-id:references:cc:in-reply-to:to;
 bh=nGp/+75iqlq3uduDZuD3kTDOrfn+KoznVQbzyWd/W0o=;
 b=hhE6RsMK+EvPLcyVyXMPZnsRSInu0D5aovTTxU2/e5XORPwP2NgweQvx/hjeS9/18m
 ZunjBc6kIBRRoe/y+P0ybKj+dyKYUlmUJ121/kQd5kXqZ8NgDPd6o5QEW69zbl8xuw/6
 IzKr38Huh7LI+DkETVAFnO14id47ajwP8DokHjc+B0zW5IDTiJ7qN5sOGX2MLAR9jAYb
 Tyb6KPx1lumS3WWUntxr3d7dbZ1/PLGB5qofezvu/USWVuRP2tJ7fzfmuB1TbyJe3g1T
 Uu0Agl4F219ZppbrWIBdlDf3AdT6LucgiTdM70ESck3hetoE4JVxwDDTvMzLGmVE0n6/
 1ZcA==
X-Gm-Message-State: AOAM532HFfsLG+fY5bE58uCavf1akPiARTuJZKt/y9ZA3X9GcZJBX7Bd
 nFQrEIVrMAH9cQKV4yERukAjhA==
X-Google-Smtp-Source: ABdhPJxU7IET/hCFPb/sQTpkd+UhssO24dR0raJ+KxqwUUO0QOtBkWnqsfO01aR/A7zGCXOYcrsdlw==
X-Received: by 2002:a17:90a:9c6:: with SMTP id
 64mr10932757pjo.83.1590772309919; 
 Fri, 29 May 2020 10:11:49 -0700 (PDT)
Received: from ?IPv6:2601:646:c200:1ef2:2dc1:c1e9:9ff7:54d4?
 ([2601:646:c200:1ef2:2dc1:c1e9:9ff7:54d4])
 by smtp.gmail.com with ESMTPSA id n8sm32418pjq.49.2020.05.29.10.11.44
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 29 May 2020 10:11:48 -0700 (PDT)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
Mime-Version: 1.0 (1.0)
Subject: Re: [BOOTLOADER SPECIFICATION RFC] The bootloader log format for
 TrenchBoot and others
Date: Fri, 29 May 2020 10:11:40 -0700
Message-Id: <7FE0DF48-C221-460E-99D5-00E42128283C@amacapital.net>
References: <20200529112735.qln44ds6z7djheof@tomti.i.net-space.pl>
Cc: grub-devel@gnu.org, linux-kernel@vger.kernel.org,
 trenchboot-devel@googlegroups.com, x86@kernel.org,
 xen-devel@lists.xenproject.org, alec.brown@oracle.com,
 alexander.burmashev@oracle.com, andrew.cooper3@citrix.com,
 ard.biesheuvel@linaro.org, dpsmith@apertussolutions.com,
 eric.snowberg@oracle.com, hpa@zytor.com, javierm@redhat.com,
 kanth.ghatraju@oracle.com, konrad.wilk@oracle.com, krystian.hebel@3mdeb.com,
 leif@nuviainc.com, lukasz.hawrylko@linux.intel.com,
 michal.zygowski@3mdeb.com, mjg59@google.com, mtottenh@akamai.com,
 phcoder@gmail.com, piotr.krol@3mdeb.com, pjones@redhat.com,
 ross.philipson@oracle.com
In-Reply-To: <20200529112735.qln44ds6z7djheof@tomti.i.net-space.pl>
To: Daniel Kiper <daniel.kiper@oracle.com>
X-Mailer: iPhone Mail (17E262)
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=luto@amacapital.net; helo=mail-pl1-x633.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 29 May 2020 16:48:11 -0400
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
X-List-Received-Date: Fri, 29 May 2020 17:11:53 -0000



> On May 29, 2020, at 4:30 AM, Daniel Kiper <daniel.kiper@oracle.com> wrote:=

>=20
> =EF=BB=BFHey,
>=20
> Below you can find my rough idea of the bootloader log format which is
> generic thing but initially will be used for TrenchBoot work. I discussed
> this proposal with Ross and Daniel S. So, the idea went through initial
> sanitization. Now I would like to take feedback from other folks too.
> So, please take a look and complain...

> In general we want to pass the messages produced by the bootloader to the O=
S
> kernel and finally to the userspace for further processing and analysis. B=
elow
> is the description of the structures which will be used for this thing.

Is the intent for a human to read these, or to get them into the system log f=
ile, or are they intended to actually change the behavior of the system?

IOW, what is this for?=

