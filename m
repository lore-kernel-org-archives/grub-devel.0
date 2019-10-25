Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iO0tj-00082F-HD
	for mharc-grub-devel@gnu.org; Fri, 25 Oct 2019 10:49:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49662)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mathieu.trudel-lapierre@canonical.com>)
 id 1iO0tf-0007v8-6W
 for grub-devel@gnu.org; Fri, 25 Oct 2019 10:49:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mathieu.trudel-lapierre@canonical.com>)
 id 1iO0td-000653-Og
 for grub-devel@gnu.org; Fri, 25 Oct 2019 10:48:59 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:33090)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <mathieu.trudel-lapierre@canonical.com>)
 id 1iO0td-000645-Gy
 for grub-devel@gnu.org; Fri, 25 Oct 2019 10:48:57 -0400
Received: from mail-io1-f71.google.com ([209.85.166.71])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <mathieu.trudel-lapierre@canonical.com>)
 id 1iO0tb-0000p3-Jt
 for grub-devel@gnu.org; Fri, 25 Oct 2019 14:48:55 +0000
Received: by mail-io1-f71.google.com with SMTP id g126so1903337iof.3
 for <grub-devel@gnu.org>; Fri, 25 Oct 2019 07:48:55 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=baqM5N93L/5V40l6MbR9WF640z2ZdPIpFB6woUduiHI=;
 b=Yls968jfl5Osib+JiuwjAIqScyhC9kkKAyZXg+44BbEnRiZ8r9o2vbihqyHS7G8S6H
 5M/Ag/+csEvSLuluxe+6WRXUqRaMoVe/k7glk4sMzHjH3JwXgFCtRNoryLs/E4gMTQD5
 qE7/GkId8o3+3wyoVeqv7N5ZlDiTJEkja0nmVfkXWA2mN9mxkHG0q1/ZRtSBQTD+kpvu
 dOpSSnA+Kob3+awW9QJVJpLxou8Ox/mlQNPRoBC+cnJilsZbCZdXkyHofh07hefGgHy+
 zpeY7l2/p1JR9hyBZ9HEKQrW5JIR7VMye3DMKJw7qtcOnPj5jsJDLU9Xtz1ZllAGXqp8
 XBvA==
X-Gm-Message-State: APjAAAVc8X13Q+x4aHZ0o+vDGQ49+AZ6JBYlPb0Ynq6jS0frtHvaSlBd
 LZG9cAGFrqOW9hDD6P6wA615sx9rSXi/MF7VgVFjZih/k4K+jj3egTxsgguYxzbeWiRRwZKOviQ
 982Uu7UFlIGEwKbVMrLgm+ynkDlAyHOFktRvHeoUS9TRO
X-Received: by 2002:a6b:8b0a:: with SMTP id n10mr3987969iod.280.1572014934675; 
 Fri, 25 Oct 2019 07:48:54 -0700 (PDT)
X-Google-Smtp-Source: APXvYqwFx6UKASWlNnhcR18MFvnIB3xzdA+Hte40TzNQObsF297/nqA1U5rVpA9iiCBlqrAju5Zzi41zkON0T6mXk3w=
X-Received: by 2002:a6b:8b0a:: with SMTP id n10mr3987946iod.280.1572014934343; 
 Fri, 25 Oct 2019 07:48:54 -0700 (PDT)
MIME-Version: 1.0
References: <20191025142754.1514-1-mathieu.trudel-lapierre@canonical.com>
In-Reply-To: <20191025142754.1514-1-mathieu.trudel-lapierre@canonical.com>
From: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
Date: Fri, 25 Oct 2019 10:48:43 -0400
Message-ID: <CAF_rnBTmaYMpAK9SfRvv1t+HwpRznuctjKUK=34a3vJJZcQ3xQ@mail.gmail.com>
Subject: Re: [PATCH] tpm: Pass unknown error as non-fatal, but debug print the
 error we got
To: Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Fri, 25 Oct 2019 14:49:02 -0000

On Fri, Oct 25, 2019 at 10:28 AM Mathieu Trudel-Lapierre
<mathieu.tl@gmail.com> wrote:
>
> Signed-off-by: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
> Patch-Name: ubuntu-tpm-unknown-error-non-fatal.patch
> ---
>  grub-core/commands/efi/tpm.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
>

I see I omitted to explain why I'm proposing this.

I've seen a couple of reports so far of issues with booting with TPM
measurement enabled, when the firmware has TPM enabled, on some
hardware.

In particular, this has happened on a Dell laptop at Plumbers this
year (an older model XPS15 IIRC), and a few different models of
laptops/motherboards. Some report having a TPM, and some do not:

HP EliteBook 820 G4 (Infineon SLB9670?)
ASUS M32CD4-K motherboard (unknown)
ASUS ROG GL553VE Laptop (unknown)
ASUS ZenBook 3 UX390UA (unknown)
ASUS Zenbook UX305FA (unspecified TPM)
ASUS ZenBook UX303UA (unknown)
ASUS 2O7HSV6 ??

See https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/1848892.

Unfortunately the reports are not of great quality, but I'm starting
to worry about what exactly is wrong, if it's really a firmware / TPM
issue or a bug in the TPM code.

For now, it seems like the best is to get more information as to what
exactly the failure is (hence grub_dprintf()), and treating these
errors as non-fatal so people can still boot.

After briefly discussing this with others, it's not clear whether all
the affected systems really do have a TPM, but they might still report
in firmware that they do. Are we running into a case where the
firmware wrongly reports there is a TPM, but fails to do any
measurements?

Kindly,

-- 

Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
Freenode: cyphermox, Jabber: mathieu.tl@gmail.com
4096R/65B58DA1 818A D123 0992 275B 23C2  CF89 C67B B4D6 65B5 8DA1

