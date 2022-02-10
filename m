Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIET3-0002lE-3B
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 13:46:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55656)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nIESz-0002jN-IH
 for grub-devel@gnu.org; Thu, 10 Feb 2022 13:46:53 -0500
Received: from [2607:f8b0:4864:20::b29] (port=43729
 helo=mail-yb1-xb29.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1nIESw-0002z6-Ij
 for grub-devel@gnu.org; Thu, 10 Feb 2022 13:46:52 -0500
Received: by mail-yb1-xb29.google.com with SMTP id 192so18063156ybd.10
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 10:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20210112.gappssmtp.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=X6+37Fwwu8bHt9aCUVN4FBVyCRxcR9V4XhiLWjyIq8M=;
 b=lEYy6A47A/lxZpB8x+dqhKDpGC7LuVuTF8DyqBudvmD60ZX2oXo/YggtjNmhnuB0Fx
 241a/h2lfcNK6BmsuIo0MrsSaK75fomZWWXxoNKPcdidAf0O2PNkfPP1/zBSdt2jWqwu
 54+WQvMIs/0LpupTrxc9GX8kkm4mNWTll0aF0GkvcWFRyJ6SNjg3tJ6P6AXLXptW37WZ
 6Hq0mrzUTYwBx8jGGTctJ/9mPTa/dBYhilV260a67FAf49DN7xHehBBsV4tMNmuXN3vn
 zqm0Ms7HITCP65/D2/gZi2ISqqR9fFFl2Xf3BNopzyVY5nz+s5VStvrBmBvVESfG2J6f
 FrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=X6+37Fwwu8bHt9aCUVN4FBVyCRxcR9V4XhiLWjyIq8M=;
 b=ETler2XTbdwgpSf4fBSOPPn9D66xpfkHotHYpbZiRMJeUqJHl4b0PORfgcFDNH48eh
 2pLWyrQjIKg081lFJiHXJ4RW0phgZP7kgr5ZieqPS4j6DLGqR0NaCl6IXzEDtoQUaBUe
 ZpQFo+Jd70Wf185k+j/re3f4oRRmVjog+D/CCljD6XzY7KR4ALvdlkX8mjDli8xQv84M
 U57dm3wmP0luCpLc7bKjkTbeRd1wwE2pejbt0sE47fGOvu2sL2XSGcFrhSwQl5pqBs62
 Qsp7oysfid3wm+Nso5RT5bUdgLLRSlwtzK8ZdOn5qnzn4F8heCFk8HgBA5UqZztoUScF
 U5ow==
X-Gm-Message-State: AOAM530eWl2XyaEWANwWrfVY7WLZWs+gk10s51hfDVDOa+fBi5glkTPK
 llEYyAPxf4gkvpdrg1BnNNZ7zBQsDo22PDmpLw8+27sMeFEFDKP7
X-Google-Smtp-Source: ABdhPJyQZIaHI71i6oKH69gIU0EB2PP+AY9PA28foEontwS1viMkqVgQVewXMzq2SWzX6XCN5WX4dOqJcLFojaKSgxA=
X-Received: by 2002:a81:9f0c:: with SMTP id s12mr9406769ywn.190.1644518809293; 
 Thu, 10 Feb 2022 10:46:49 -0800 (PST)
MIME-Version: 1.0
References: <CAJCQCtQFFYgrNy2yO8b3qm0F0cvKsUjojhz00GwmYeCABmEkfw@mail.gmail.com>
 <YgUl2cl+gFcGueY+@csclub.uwaterloo.ca>
In-Reply-To: <YgUl2cl+gFcGueY+@csclub.uwaterloo.ca>
From: Chris Murphy <lists@colorremedies.com>
Date: Thu, 10 Feb 2022 11:46:33 -0700
Message-ID: <CAJCQCtStVRoXQmgQv2k7hEYopXDstP=tSpUznMdJosS2qek+4g@mail.gmail.com>
Subject: Re: How to boot Windows when Bitlocker enabled with key sealed in TPM
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::b29
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::b29;
 envelope-from=chris@colorremedies.com; helo=mail-yb1-xb29.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 10 Feb 2022 18:46:54 -0000

On Thu, Feb 10, 2022 at 10:18 AM Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
>
> On Mon, Feb 07, 2022 at 04:48:43PM -0700, Chris Murphy wrote:
> > One idea I've heard floated is, having GRUB alter efivars such that
> > BootNext is changed to do a one time boot of Windows, instead of using
> > chainloader. If BIOS, use chainloader as now. If UEFI, set BootNext
> > efi variable? This has the benefit of working even on UEFI systems
> > which aren't BitLocker encrypted.
> >
> > Can GRUB modify efivars now? If not, what work would be needed to
> > enable GRUB to modify efivars? Alternatives?
>
> I am pretty sure I have read of cases where systems used such low quality
> flash for their UEFI variables that they broke after being written too
> many times.  I think Ubuntu had a bug that caused it to rewrite some
> UEFI variable ever boot that initially spotted the problem or something
> like that.  Cheap flash is often 10000 writes or even less in some cases.
>
> But rewriting the variable each time you boot sounds like a "Don't do
> that" thing.

Not every boot. Just when the user picks the Windows entry in the
menu. Anyway, the death of NVRAM is orthogonal to the issue, which is
that the current paradigm isn't working for newer systems. Eventually
it'll be the common case. So is the idea to just leave it broken, or
fix it? At a certain point it makes more sense to stop creating
Windows boot entries if they're not going to work.

Also, systemd-boot is going to support BootNext.
https://github.com/systemd/systemd/pull/22043/commits/661615a0afacee3545cde0a48286c0fef983f8fe



-- 
Chris Murphy

