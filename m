Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yrqix-0005uX-Oh
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 12:38:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38959)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrqiv-0005uL-1F
	for grub-devel@gnu.org; Mon, 11 May 2015 12:38:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrqis-0002Z5-Ha
	for grub-devel@gnu.org; Mon, 11 May 2015 12:38:31 -0400
Received: from mail-wi0-x22a.google.com ([2a00:1450:400c:c05::22a]:35501)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrqis-0002Yo-AO
	for grub-devel@gnu.org; Mon, 11 May 2015 12:38:30 -0400
Received: by widdi4 with SMTP id di4so112994744wid.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 09:38:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=/NKskq3KY/P3KO3qw8Bgmueax3v7LRyJTax5euSEce8=;
	b=PntghHLHTQb39ZbtXzQKMgNjgEBCenbcFRqk0Iyn7zijFOM2wwwk0IUJaY2ZmvwEZQ
	SobrDA/RU9AhgvAH7tyc7uMB39KJgy0HGmWUdc52R2LiM/9C2J7M75liW+DdGEYOjncW
	a2QAwhBKuqIhtbrdblgd+W38i7nTFtwJB0126TYK+HSLEDU2NZHoUA8DEt5j1r1OVKmj
	JAyp6JXUJA/gjF4UFxc/x/RsUM2UHlc5oQEV0nqe/ubidtgTpGkgRGye0o1l1FsJQUcA
	4uAK/x5cmJlojskLFIfu1XYd41xidzHsihAXTJ46Ch9LTE7jEFdwZfcIaLRqUf8EZJ72
	kSYw==
MIME-Version: 1.0
X-Received: by 10.180.81.104 with SMTP id z8mr21945981wix.5.1431362309532;
	Mon, 11 May 2015 09:38:29 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 09:38:29 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 09:38:29 -0700 (PDT)
In-Reply-To: <20150511162637.GA2794@l.oracle.com>
References: <1422640768-28181-1-git-send-email-daniel.kiper@oracle.com>
	<20150209175505.GC2227@olila.local.net-space.pl>
	<20150511162637.GA2794@l.oracle.com>
Date: Mon, 11 May 2015 18:38:29 +0200
Message-ID: <CAEaD8JMSk+y21e+dZd6h-Pju8iaMn4F5cACRd7FnonU_W4Sw9A@mail.gmail.com>
Subject: Re: Is: grub2-mkconfig detecting ELF files the multiboot2 header and
	using proper module. Was:Re: [PATCH 0/5] multiboot2: Enable EFI boot
	services usage in loaded images
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Content-Type: multipart/alternative; boundary=f46d04426b640130040515d102c4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22a
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org, ian.campbell@citrix.com,
	stefano.stabellini@eu.citrix.com, andrew.cooper3@citrix.com,
	Daniel Kiper <daniel.kiper@oracle.com>, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, jbeulich@suse.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 May 2015 16:38:34 -0000

--f46d04426b640130040515d102c4
Content-Type: text/plain; charset=UTF-8

On May 11, 2015 6:26 PM, "Konrad Rzeszutek Wilk" <konrad.wilk@oracle.com>
wrote:
>
> On Mon, Feb 09, 2015 at 06:55:05PM +0100, Daniel Kiper wrote:
> > Hi all,
> >
> > On Fri, Jan 30, 2015 at 06:59:23PM +0100, Daniel Kiper wrote:
> > > Hi,
> > >
> > > This patch series enable EFI boot services usage
> > > in loaded images by multiboot2 protocol.
> >
> > Guys, do you have any comments on this patch series?
> > Should I fix something? Could you apply them to GRUB2 tree?
>
> Hey,
>
> Follow up part of this is to make 20_linux_xen.in be able to detect
> whether Xen.gz can be loaded using multiboot2.
>
> I was thinking to piggy-back on the patches which dropped
> the check on CONFIG_XEN_DOM0 in the Linux kernel config file
> as (I think so) it was inspecting the ELF of the Linux kernel
> and determining if it has ".note.Xen" (see
> http://xenbits.xen.org/docs/4.3-testing/misc/dump-core-format.txt or
>
http://wiki.xen.org/wiki/X86_Paravirtualised_Memory_Management#Start_Of_Day)
> and using some of that logic to inspect the Xen to find
> the MB2 header?
>
See grub-file tool. Possibly it's still only in next branch
> But I am having a hard time finding them? Vladimir do you remember
> where they might be?
>
> Thank you!

--f46d04426b640130040515d102c4
Content-Type: text/html; charset=UTF-8

<p dir="ltr"><br>
On May 11, 2015 6:26 PM, &quot;Konrad Rzeszutek Wilk&quot; &lt;<a href="mailto:konrad.wilk@oracle.com">konrad.wilk@oracle.com</a>&gt; wrote:<br>
&gt;<br>
&gt; On Mon, Feb 09, 2015 at 06:55:05PM +0100, Daniel Kiper wrote:<br>
&gt; &gt; Hi all,<br>
&gt; &gt;<br>
&gt; &gt; On Fri, Jan 30, 2015 at 06:59:23PM +0100, Daniel Kiper wrote:<br>
&gt; &gt; &gt; Hi,<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; This patch series enable EFI boot services usage<br>
&gt; &gt; &gt; in loaded images by multiboot2 protocol.<br>
&gt; &gt;<br>
&gt; &gt; Guys, do you have any comments on this patch series?<br>
&gt; &gt; Should I fix something? Could you apply them to GRUB2 tree?<br>
&gt;<br>
&gt; Hey,<br>
&gt;<br>
&gt; Follow up part of this is to make <a href="http://20_linux_xen.in">20_linux_xen.in</a> be able to detect<br>
&gt; whether Xen.gz can be loaded using multiboot2.<br>
&gt;<br>
&gt; I was thinking to piggy-back on the patches which dropped<br>
&gt; the check on CONFIG_XEN_DOM0 in the Linux kernel config file<br>
&gt; as (I think so) it was inspecting the ELF of the Linux kernel<br>
&gt; and determining if it has &quot;.note.Xen&quot; (see<br>
&gt; <a href="http://xenbits.xen.org/docs/4.3-testing/misc/dump-core-format.txt">http://xenbits.xen.org/docs/4.3-testing/misc/dump-core-format.txt</a> or<br>
&gt; <a href="http://wiki.xen.org/wiki/X86_Paravirtualised_Memory_Management#Start_Of_Day">http://wiki.xen.org/wiki/X86_Paravirtualised_Memory_Management#Start_Of_Day</a>)<br>
&gt; and using some of that logic to inspect the Xen to find<br>
&gt; the MB2 header?<br>
&gt;<br>
See grub-file tool. Possibly it&#39;s still only in next branch<br>
&gt; But I am having a hard time finding them? Vladimir do you remember<br>
&gt; where they might be?<br>
&gt;<br>
&gt; Thank you!<br>
</p>

--f46d04426b640130040515d102c4--

