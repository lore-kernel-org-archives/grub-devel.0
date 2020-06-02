Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jfv7I-0001mC-6P
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2020 20:49:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49430)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <luto@amacapital.net>)
 id 1jfv7F-0001kC-S6
 for grub-devel@gnu.org; Mon, 01 Jun 2020 20:49:17 -0400
Received: from mail-pf1-x444.google.com ([2607:f8b0:4864:20::444]:45808)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <luto@amacapital.net>)
 id 1jfv77-0000yG-Ux
 for grub-devel@gnu.org; Mon, 01 Jun 2020 20:49:14 -0400
Received: by mail-pf1-x444.google.com with SMTP id a127so2215923pfa.12
 for <grub-devel@gnu.org>; Mon, 01 Jun 2020 17:49:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amacapital-net.20150623.gappssmtp.com; s=20150623;
 h=content-transfer-encoding:from:mime-version:subject:date:message-id
 :references:cc:in-reply-to:to;
 bh=6DuNPAr1idaRpwQ6WcJVhQL920mjQAymmj650iV94eU=;
 b=ndyJivolQhyu2G6jZDIL/3xVQMu7J5dCWIi8tQ/LjVvOwidJUN8YvCAT0/yuqk2SYn
 R4nZnux60kel9RdDMcg9ElcTdIBIKVsMFEVXLh6Cd8nv1K7YkJAPlZrGIj9VPCGHiqUw
 dMFHYBHgHuD1VjhfkClysZHfdh/5YndQ0eZ9FmVGMvZJ0qhjbOm8Sixdn5CxrUUh7Pmj
 FQWkh0mrQY541Kp7+1Szbp7whjwhMeTbVABof07h8P15E6dOJavDM+ozdvQ+v8EhU8eY
 lCWi/i8QKhQ3gYmlrx19jXmtp/mFfUsTBahzCXKpq1nfwCU3siOU577JZi9f7VTy7e2Z
 +EYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:content-transfer-encoding:from:mime-version
 :subject:date:message-id:references:cc:in-reply-to:to;
 bh=6DuNPAr1idaRpwQ6WcJVhQL920mjQAymmj650iV94eU=;
 b=p4eyDUhRe7bFw5GK9iusAjhBHQCdxcvurUh9yposNjtZyhw1DxTDiByCRqyCitdjAt
 6BwEUR3wKCYdgew6eXTMTErbpMXGFhuroH9NAYGtFooe4HoGzcT2Rqys37irHHoFEnLA
 SwQhO34yOUypkJRM1QELBVdCEUrnxcUlHpEDfU+NxjRiKlL9EvUd+TGmWrWcJzCkjsyv
 +wvzNpMJhkeCHr8NVqZg73QmgiM5g6utzAEPA89O+G8UTnn7gdkxTJ92fEfB+S5CeC2T
 ZDWgwm7vlzVdVAIEvc8z4Tje5FGmdoXSbzX3f6xtGAzD1bqjH0Q6Z5Y9Q3iVMEiUYxiZ
 ABLw==
X-Gm-Message-State: AOAM532AWKRz6qITYrjECHw/pVQtJWjo1i1MAys97uZb4zmvLytfMXot
 TsvV2v1ISYvZlBScF8pMIAQyQQ==
X-Google-Smtp-Source: ABdhPJwwKAthNUesiDBD7YBKyp9KP/QdlfGLvwvBIEuDXnh4HnLacRhZ80oPYfmXhDu3TQjDiJEjMA==
X-Received: by 2002:a63:4d5a:: with SMTP id n26mr22321711pgl.85.1591058947202; 
 Mon, 01 Jun 2020 17:49:07 -0700 (PDT)
Received: from ?IPv6:2601:646:c200:1ef2:d9a3:6ef8:19c1:abf4?
 ([2601:646:c200:1ef2:d9a3:6ef8:19c1:abf4])
 by smtp.gmail.com with ESMTPSA id i26sm536576pfo.0.2020.06.01.17.49.05
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 01 Jun 2020 17:49:06 -0700 (PDT)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Andy Lutomirski <luto@amacapital.net>
Mime-Version: 1.0 (1.0)
Subject: Re: [GRUB PATCH RFC 00/18] i386: Intel TXT secure launcher
Date: Mon, 1 Jun 2020 17:49:03 -0700
Message-Id: <C6007C2B-AEFF-4A48-B791-323CDC04266D@amacapital.net>
References: <f954e9ef-295a-a8ce-0ff8-a88ad81b01a3@apertussolutions.com>
Cc: Andy Lutomirski <luto@kernel.org>, Daniel Kiper <daniel.kiper@oracle.com>,
 Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>, grub-devel@gnu.org,
 LKML <linux-kernel@vger.kernel.org>, trenchboot-devel@googlegroups.com,
 X86 ML <x86@kernel.org>, alexander.burmashev@oracle.com,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Ard Biesheuvel <ard.biesheuvel@linaro.org>, eric.snowberg@oracle.com,
 javierm@redhat.com, kanth.ghatraju@oracle.com,
 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>, krystian.hebel@3mdeb.com,
 michal.zygowski@3mdeb.com, Matthew Garrett <mjg59@google.com>,
 phcoder@gmail.com, piotr.krol@3mdeb.com, Peter Jones <pjones@redhat.com>,
 Ross Philipson <ross.philipson@oracle.com>
In-Reply-To: <f954e9ef-295a-a8ce-0ff8-a88ad81b01a3@apertussolutions.com>
To: "Daniel P. Smith" <dpsmith@apertussolutions.com>
X-Mailer: iPhone Mail (17E262)
Received-SPF: pass client-ip=2607:f8b0:4864:20::444;
 envelope-from=luto@amacapital.net; helo=mail-pf1-x444.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Tue, 02 Jun 2020 00:49:18 -0000



> On Jun 1, 2020, at 5:14 PM, Daniel P. Smith <dpsmith@apertussolutions.com>=
 wrote:
>=20
> =EF=BB=BFOn 6/1/20 3:39 PM, Andy Lutomirski wrote:
>>>> .
>=20
> In other words, the log for the relaunch to attest what is currently
> running is really no less useful than using the first launch log to
> attest to the what was running in the first launch.
>=20

Maybe it would help if you give some examples of what=E2=80=99s actually in t=
his log and why anyone, Linux or otherwise, cares for any purpose other than=
 debugging.  We=E2=80=99re talking about a log written by something like GRU=
B, right?  If so, I=E2=80=99m imagining things like:

GRUB: loading such-and-such module
GRUB: loading the other module
GRUB: loading Linux at /boot/vmlinuz-whatever
GRUB: about to do the DRTM launch. Bye-bye.

This is surely useful for debugging.  But, if I understand your security mod=
el correctly, it=E2=80=99s untrustworthy in the sense that this all comes fr=
om before the DRTM launch and it could have been tampered with by SMM code o=
r even just a malicious USB stick.  Or even a malicious compromised kernel o=
n the same machine. So you could hash this log into a PCR, but I don=E2=80=99=
t see what you=E2=80=99ve accomplished by doing so.

Or have I misunderstood what this log is?  Perhaps you=E2=80=99re talking ab=
out something else entirely.=

