Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qKJPY-0005o9-AX
	for mharc-grub-devel@gnu.org; Fri, 14 Jul 2023 10:04:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qKJPV-0005nn-H1
 for grub-devel@gnu.org; Fri, 14 Jul 2023 10:04:41 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qKJPT-0002PJ-Q0
 for grub-devel@gnu.org; Fri, 14 Jul 2023 10:04:41 -0400
Received: by mail-io1-xd36.google.com with SMTP id
 ca18e2360f4ac-783549ef058so72736039f.2
 for <grub-devel@gnu.org>; Fri, 14 Jul 2023 07:04:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689343478; x=1691935478;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=pZYEu5j30f57vfgf4FWL4vfBfFDgp1Z+9MTpITno44E=;
 b=nGO5rhffY2/WpgErmGHjHfgLNNfuTQmdetIA11TDsF5xzRQ2F3HUTRwduGD2j5K76/
 iGbz6KPc0Dg8GziCmJ6mgf1lO/q5A1eCP2Kjh5W4VE4HqD2Ttk6eNQfJTC3H2vu5lczB
 UOYfR8FvjR5EA0P/Jt8rq085cZ8dzrTcZt8EBLah07QrqEfwroPQ1gixyehEe4ZpB0r7
 EISpNqW/VAkvs+qNCHgDylo25eNaOFZSUMhdnzOuSR81a5qS0OoZuP3B8qYwW1piNhhc
 NkK73RQgMy29bqeV6CPRPoIE5Ns+3Xy5F0QmIaqZxF/SZQgZMdDJJXtmYoO+sfjVcgru
 pUSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689343478; x=1691935478;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=pZYEu5j30f57vfgf4FWL4vfBfFDgp1Z+9MTpITno44E=;
 b=T309ww+EaxWARD4RzzOkQKkRKbL3h2gKBXOEWo04IXgdxqyrNQ8QiQE13pmoNK7Njm
 PCDjAZCvcq5Y4DF5xg2bZ/NhH07kW02WxsAxrRSS9zMBtvlplDgh3CbXzjgEiV/DVJZx
 Zsgdx/uy9Nb19HuonfhCzB2h4xSjJUOUqu4MTAt1X0HK5EKT+2G9njNGVc72qaCPZTU9
 9WdqHvhAE6ZD0ShiARme9jkXe/xfnH5Tq05K3RVYqLV6nSPyLXPb57VS+A1GeIz3UDX4
 QAAl27Q55aFNQMrdTHBw5/41NeCfg0IQl9QQBA9q51oMcXs7OeCa0kn2CUmewiiQQgE3
 1EOg==
X-Gm-Message-State: ABy/qLZe+XEXV5Qfrl7919JzlHPf8PlTVLp5c9cg7ZDn+iErdUh12dgC
 wt/3j/elAse/JzbjGZTvhC0OBoB2fahvBpKjmgN8cFsYd+GJIA==
X-Google-Smtp-Source: APBJJlEiYH1TiK3dQDvU86yvllnEPK9g7hkXG6+DOEkHvjftcK8uQICD72/0yBH+2yqEe8ROOIVtzk+bIszM6CJlRIo=
X-Received: by 2002:a6b:760e:0:b0:786:7100:72de with SMTP id
 g14-20020a6b760e000000b00786710072demr4748777iom.16.1689343478081; Fri, 14
 Jul 2023 07:04:38 -0700 (PDT)
MIME-Version: 1.0
References: <a91129c1-d459-bcce-83c9-2ccf8e214e5e@cyano.uk>
 <84e90f38-bc75-3725-333e-a529fa60dfa1@cyano.uk>
 <20230713183845.fdijjaxm4vqdnmjj@tomti.i.net-space.pl>
 <812cd4da-9b3b-edbe-23e4-208bb4b5d926@cyano.uk>
In-Reply-To: <812cd4da-9b3b-edbe-23e4-208bb4b5d926@cyano.uk>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 14 Jul 2023 16:04:27 +0200
Message-ID: <CAEaD8JMGjvm4A0J2PiKfg-4SRY+SFCTyzWDbaiy-0a_tyKn2tw@mail.gmail.com>
Subject: Re: How to detect the amount of RAM on non-EFI platforms?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000ea2dfa060072ed9c"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=phcoder@gmail.com; helo=mail-io1-xd36.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 14 Jul 2023 14:04:42 -0000

--000000000000ea2dfa060072ed9c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 14 juil. 2023, 05:25, Cyan via Grub-devel <grub-devel@gnu.org> a
=C3=A9crit :

> Hi Daniel,
>
> On 7/14/23 02:38, Daniel Kiper wrote:
> > On Tue, Jul 11, 2023 at 09:37:15PM +0800, Cyan Yang via Grub-devel wrot=
e:
> >
> > You are mixing enum and int types. The function should return 0 here.
> >
>
> Yes, the hook function should return zero instead of enum vaule
> GRUB_ERR_NONE.
>
>
> > Anyway, I think it would be nice if you could upstream this module.
> > Potentially other people may find it useful.
> >
>
> Thanks for the suggestion, and yes I was planning to upstream this
> module. However, a serious issue have been discovered during the initial
> test, made me concerning that this way of presenting the amount of
> physical memory should not be considered as the primary way:
>
> When running on a VM it did not report the real amount of system memory.
> A few hundred KiB of memory was left undetected, probably reserved by
> firmware or hardware.
>
> Here's an example, on a Virtualbox VM:
>
> grub> phymem
> The total system memory is 8191 MiB (8589539328 bytes).
>
> while allocated RAM for the VM is 8192MiB (8589934592 Bytes).
>
> Users usually expect the real amount, which should be a multiple of e.g.
> 2MiB or even bigger. My code[1] is currently rounding the result to the
> closest multiple of 2MiB or 128MiB, which depends on platform. The
> number is totally an assumption, and there's a chance that some systems
> can reserve more than that.
>
> So basically there are two options:
>
> 1. We detect the amount of system memory by traversing the GRUB memory
> map, return it as is, do not process the result. Downside of this is,
> that users who write scripts should pay attention to the possible
> "cutout", to avoid using a multiple of 1MiB while doing comparisons:
>
> # This should be avoided if we choose the first option
> if [ $total_mem -lt 8192 ] ; then
>
> 2. Provide a more accurate way of detecting the amount of physical
> memory. Downside of this is there will be more code to write, and more
> lot more work to do, as the detection logic probably is platform dependen=
t.
>
Just add an option to consider "reserved" memory as available. User's
choice. Fire you it's a single if.

>
> Thanks,
> Cinhi
>
> [1]: https://github.com/AOSC-Dev/grub/tree/grub-2.06-aosc
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000ea2dfa060072ed9c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 14 juil. 2023, 05:25, Cyan via Grub-devel &lt;=
<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&gt; a =C3=A9cr=
it=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Daniel,<br>
<br>
On 7/14/23 02:38, Daniel Kiper wrote:<br>
&gt; On Tue, Jul 11, 2023 at 09:37:15PM +0800, Cyan Yang via Grub-devel wro=
te:<br>
&gt;<br>
&gt; You are mixing enum and int types. The function should return 0 here.<=
br>
&gt;<br>
<br>
Yes, the hook function should return zero instead of enum vaule<br>
GRUB_ERR_NONE.<br>
<br>
<br>
&gt; Anyway, I think it would be nice if you could upstream this module.<br=
>
&gt; Potentially other people may find it useful.<br>
&gt;<br>
<br>
Thanks for the suggestion, and yes I was planning to upstream this<br>
module. However, a serious issue have been discovered during the initial<br=
>
test, made me concerning that this way of presenting the amount of<br>
physical memory should not be considered as the primary way:<br>
<br>
When running on a VM it did not report the real amount of system memory.<br=
>
A few hundred KiB of memory was left undetected, probably reserved by<br>
firmware or hardware.<br>
<br>
Here&#39;s an example, on a Virtualbox VM:<br>
<br>
grub&gt; phymem<br>
The total system memory is 8191 MiB (8589539328 bytes).<br>
<br>
while allocated RAM for the VM is 8192MiB (8589934592 Bytes).<br>
<br>
Users usually expect the real amount, which should be a multiple of e.g.<br=
>
2MiB or even bigger. My code[1] is currently rounding the result to the<br>
closest multiple of 2MiB or 128MiB, which depends on platform. The<br>
number is totally an assumption, and there&#39;s a chance that some systems=
<br>
can reserve more than that.<br>
<br>
So basically there are two options:<br>
<br>
1. We detect the amount of system memory by traversing the GRUB memory<br>
map, return it as is, do not process the result. Downside of this is,<br>
that users who write scripts should pay attention to the possible<br>
&quot;cutout&quot;, to avoid using a multiple of 1MiB while doing compariso=
ns:<br>
<br>
# This should be avoided if we choose the first option<br>
if [ $total_mem -lt 8192 ] ; then<br>
<br>
2. Provide a more accurate way of detecting the amount of physical<br>
memory. Downside of this is there will be more code to write, and more<br>
lot more work to do, as the detection logic probably is platform dependent.=
<br></blockquote></div></div><div dir=3D"auto">Just add an option to consid=
er &quot;reserved&quot; memory as available. User&#39;s choice. Fire you it=
&#39;s a single if.=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote"=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">
<br>
Thanks,<br>
Cinhi<br>
<br>
[1]: <a href=3D"https://github.com/AOSC-Dev/grub/tree/grub-2.06-aosc" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://github.com/AOSC-Dev/gr=
ub/tree/grub-2.06-aosc</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000ea2dfa060072ed9c--

