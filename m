Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcZot-00025l-32
	for mharc-grub-devel@gnu.org; Mon, 18 Oct 2021 17:05:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42772)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1mcZoj-00023D-IA
 for grub-devel@gnu.org; Mon, 18 Oct 2021 17:05:11 -0400
Received: from mout.gmx.net ([212.227.15.18]:43783)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <schierlm@gmx.de>) id 1mcZog-0006sF-4A
 for grub-devel@gnu.org; Mon, 18 Oct 2021 17:05:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1634591100;
 bh=1jkpyw6ZpTSz6iNQjDWZ7wsuOKZShnBOjiibDrQsw/Y=;
 h=X-UI-Sender-Class:To:Cc:References:From:Subject:Date:In-Reply-To;
 b=Rm7guDFy2nBK0EBmoZXJ9/QnxUUoLqrsigW+SGprykUeDooQCnhBuEiuDb6ECUs+r
 M8EBHYsiepGug6c+Lr3Q+B18tsgZezaybnBycobkRoSAWC1O2E/7555YJtTBFeGOU/
 MS1UCrdZeK9rPuM//IR4dNEw0h3iQ6Ynhed7O0ZA=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.178.23] ([84.130.54.191]) by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N2mBa-1mhqgJ3ogG-0134l9; Mon, 18
 Oct 2021 23:04:59 +0200
To: development@efficientek.com
Cc: grub-devel@gnu.org, rharwood@redhat.com
References: <4843ae84-c53c-cc25-0f51-5f8c98580c30@gmx.de>
 <20211018152932.116034f5@crass-HP-ZBook-15-G2>
From: Michael Schierl <schierlm@gmx.de>
Subject: Re: [PATCH 2/2] Make a "gdb" dprintf that tells us load addresses.
Message-ID: <76e8c7c9-973e-167c-1d34-c867122f96f5@gmx.de>
Date: Mon, 18 Oct 2021 23:04:59 +0200
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
MIME-Version: 1.0
In-Reply-To: <20211018152932.116034f5@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: de-DE
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:nwnWLSqReqm2YMn03rJM6hLvohkobqA2kX0JqpiSu0T2N7/FuTx
 Ah7grL75Ug00b2BUw5xgw38+w9ScIvVP8ZWSWUaYsEz7lZh9s2kg8ILf/oWtbFrnrQlRTIz
 uHi/YH0kAZRm4xCVX/CpEnMb7BPKhhKsq4gbeMVq6P572GDC+M6d+8XZDIpCnl/rRxMyieC
 daMye5NhG6rS6Goc67jPQ==
X-UI-Out-Filterresults: notjunk:1;V03:K0:LKCt3IggCeA=:yMkbBGN/8Qvdf4ChTkk3TR
 kFOwQDnSN1jn/djM1GZEujQw7TT3ovzjF6TLFAzn7V/4Ejuv7LzOV00yB2ch50V+MAWJpxY4S
 sununzLSABCcmEllguKG6sEKoVBHWnHaItZSWoc2u3HNMwjaOG5A4wq6bGcTTSlPn0C+GfmzS
 qzVBM5Yu5thf91iy5cn7WWZsj31Vii5zrhV0q4bfvutwNySwffKn0IVURFyQa0rOwULyGKY+L
 C16Zld6ROkKTI3/4ETfwl+VarCsLAUzMS01ahFwDX52hMkUpQH/6x+2pveXnU3/he1duhgwEd
 EbK1J70ybyi6bia2qER0tDnR5kAjUaKO+o5CgbVNXGbMjnv4fGwQsGOawFpqhIaf8RSpK8SIM
 6DnSfuA9JimQS1Rf0e6K8a4IV3c16aoto5MMtAt+VupiucPj8EM3edOiU+vC+xNB9nOGyOUdd
 xlhVOpC3f3x9lvPieuiObRtum83FU79TcRIA4DhRtuePct+wPSb3LkzqTTM2C3msIIo11tzyF
 X8sM3FdQx7aTQjPvY0KSqmuU4O5nJdIzrpZXERpuXFhGpwA65u56M+9lm7Fv1u3f6T88wujSY
 rnfHgtphhg8JZcyRlxpnbR0k5pC3P2LBT9x4q4KXduuyvY008M6DIffzhsPdqRWe2rNozUO+r
 9kgf9iKVxC2yg6IAZtcb80tS0DQGarzkmmIMcHwrl70kxNIBA8BdHxZfAXE/jC+Jig3FWTTiG
 IoZjf45wQQ7Y+w3ipb7z5YXKHWs8i2HAQojKGQHNHiCFK/1bF+xtR7PvDXdBL9MKzF5OhdRmF
 Zpq7XLvSe2UJ9kHVtU1dAaHQPAS6x/ZPdX0iLd1nHSdU5DIWJSWEVX/rfCaTWL01Y/q7resY5
 mOCQaoZvw/YQIRS79LQQ4bCq/aHI+9O5RyduAJdSwSIog2tVYGN2QWH0yYaqmb7Gw/7FM6j7Y
 i2g84NIWbZa44DZLZk7z4ncsd98oo0Nc4gLVUmmPGAIMI7+9ECdmcuB7TrD5egcYl8ihJlBuc
 X1GtFUDZfebGhRxKlWDxWOWdUHCowETFYC34Ka+st1HVM8DJQadrOdI+TKwRpgWUJX1Ave87R
 bYxijEEUBnyEmM=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=schierlm@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 18 Oct 2021 21:05:11 -0000


Hello,


Am 18.10.2021 um 22:29 schrieb Glenn Washburn:

> I can't say I'm a fan of another special variable, but I'd also be fine
> with that route. Another route might be a (proc) file, eg. "/gsyms",
> which outputs add-symbol-file lines for all loaded modules. This could
> be put in its own module, eg. gdb-syms, which would address the
> increasing the core image size concern below.

To be honest I was not even aware that (proc) was a thing in Grub. In
fact, procfs is not loaded in any grub I have here, and loading it does
not make any files appear in it either (if I can trust the ls command).

> If I understand this correctly, you're thinking I'm talking about
> *appending* a new line to the debug message. I'm talking about
> *prepending*. So we're on the same page, the entire message is
> formatted currently as "file:line:<debug message>".
>
> I'm not sure I understand the last sentence, the debug message as
> proposed in the patch is already a multi-line message.

Ok, then rather "every fourth line" instead of "every second line"?

I have to admit I did not actually apply and test the patch. From the
patch content, when not using qdprintf, it looked to me that the output
would be similar to

kern/efi/init.c:2222 add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/kernel.exec \\
  40005678 -s .data 40009876
kern/dl.c:1111 add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/efidisk.debug \\
  10005678 -s .data 10009876
kern/dl.c:1111 add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/ext2.debug \\
  20005678 -s .data 20009876
kern/dl.c:1111 add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/gfxterm.debug \\
  30005678 -s .data 30009876
kern/dl.c:1111 add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/normal.debug \\
  30005678 -s .data 30009876


And with prepending a newline, it would look like this:

kern/efi/init.c.c:2222
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/kernel.exec \\
  40005678 -s .data 40009876
kern/dl.c:1111
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/efidisk.debug \\
  10005678 -s .data 10009876
kern/dl.c:1111
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/ext2.debug \\
  20005678 -s .data 20009876
kern/dl.c:1111
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/gfxterm.debug \\
  30005678 -s .data 30009876
kern/dl.c:1111
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/normal.debug \\
  30005678 -s .data 30009876


And what you need to copy into gdb would be

add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/kernel.exec \\
  40005678 -s .data 40009876
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/efidisk.debug \\
  10005678 -s .data 10009876
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/ext2.debug \\
  20005678 -s .data 20009876
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/gfxterm.debug \\
  30005678 -s .data 30009876
add-symbol-file \\
/usr/lib/debug/usr/lib/grub/x86_64-efi/normal.debug \\
  30005678 -s .data 30009876

If that assumption is wrong, I am sorry for misinterpreting the patch
and stealing your time.

> Interesting idea. Also, I had thought of having an in memory ring-buffer
> for playing back debug log on a live grub.

The interesting question is how to play it back as in my experience,
GRUB usually locks up when I need this. So there is no real way to
return to the shell so you could play it back again. (On the other hand,
this would require to synchronously write the logs to disk and not
buffer them, or you would miss the last few). But probably there are
other cases where you actually could return to the prompt.


Regards,


Michael

