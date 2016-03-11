Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeUuC-0006eD-94
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 16:47:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46210)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePgq-00026s-Pc
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:13:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePgm-0005KN-QA
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:13:24 -0500
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:33863)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePgm-0005Jt-82
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:13:20 -0500
Received: by mail-wm0-x244.google.com with SMTP id p65so3320706wmp.1
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 08:13:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=nAJcyKsP1pIYeoxsCyXKP+zdB8RJzC+zk3FluXk2Ebc=;
	b=arOoe4AnRy5EUHi8KEQyv9P9j2yu+1VNQJZMjk9M/b+VPAixNCa2+fw+Sbwiwbh+bi
	wVm4Lxuhz1ITWCrpIhQJu/JGrmi079vUqgIXwh0Zbt+BkUm0yrdqIVHTcmQcuS9RRhsf
	sAbEKXk4XymzsPHrFA6n9jwxxPBPPJatJDpYw/dGwC/+hJV2Jgxuq+3sKw85s1v5CDR7
	+nDwSJdGgVIM6myGe+/q8BiazvzB6tQN4Pc6ZNWyOZ++KuOaAZ88PsoNEpmqhmcrn+Yy
	jD0nTtESYK6B+wgUFQmaZ5TuJh9TFx5E3RAFI44a7bXNfCsaKaaokMKZ6uw42g2Vmh3+
	5RXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=nAJcyKsP1pIYeoxsCyXKP+zdB8RJzC+zk3FluXk2Ebc=;
	b=IANJ+d89dd+EjkitnimFYUe3Ty/8M2szSgoWBhOxBxHIfVyCCQUPq3c1vgqPI7Xm5K
	ojbgBlzVbUD4fmpH5pxvgwq8JtiQjazD3oKpCx7QQCTsAZkA3lChR8zCaC2z8ibTwwUQ
	1ABppsV/MA87Mqv+oyH71YsHkxtEl1TkgcOr66sJcckXOmvR1vbPuCZt1TrruS0MoUCV
	+fPIJfQCB4M49ypbNCsEnZhLPCXzrxI3IRvNp/Hyo6HaiWrLe+Dup4Xl2j5YvHl4SV+O
	j88RR496IISZM2VznIUYOqpj2wniDEJ+J0J3SjrUCCZa/KIjKc38tyvI2xYkNhlqV/T9
	yLXg==
X-Gm-Message-State: AD7BkJIC0bFXuGEwP9mfAWiF/Pl5Te9VvTcbIwEsMzmq6I9T51AkEgXFiO56kBlc68nO04Pzkv2/Rj6gZ+SCYg==
MIME-Version: 1.0
X-Received: by 10.28.45.132 with SMTP id t126mr3619820wmt.86.1457712799655;
	Fri, 11 Mar 2016 08:13:19 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 08:13:19 -0800 (PST)
In-Reply-To: <20160311160635.GB3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<1456937500-7855-5-git-send-email-daniel.kiper@oracle.com>
	<CAEaD8JNoFgYTBbptLRf=vu4R9pdsD9U8hrKS5AMMaic9X0-bEg@mail.gmail.com>
	<20160311160635.GB3500@olila.local.net-space.pl>
Date: Fri, 11 Mar 2016 17:13:19 +0100
Message-ID: <CAEaD8JN7AsoaG+cAdxbRbLN8BgDMS0W5JDU9UpFok081tyxx2A@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 4/4] multiboot2: Add support for relocatable
	images
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a114228329bb385052dc83511
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::244
X-Mailman-Approved-At: Fri, 11 Mar 2016 16:47:25 -0500
Cc: "jgross@suse.com" <jgross@suse.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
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
X-List-Received-Date: Fri, 11 Mar 2016 16:13:26 -0000

--001a114228329bb385052dc83511
Content-Type: text/plain; charset=UTF-8

>
>
> > > +  if (relocatable)
> > > +    {
> > > +      if (base_addr > min_addr)
> > > +       grub_multiboot_payload_eip += base_addr - min_addr;
> > > +      else
> > > +       grub_multiboot_payload_eip -= min_addr - base_addr;
> > > +    }
> > > +
> > >
> > Why is it relative to min_addr? Sounds like it should be just an offset
>
> Ugh... IIRC, it has meaning but I forgot what. I will check it.
> However, this means that I must put comment here.
>

Is it possible that you have confused link address and minimal loading
address? How is entry usually specified in ELF? How do you suggest it
should be done in mb headers?

>
> > from base addr. What do ET_DYN files use?
>
> I will take a look.
>
> Daniel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a114228329bb385052dc83511
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><br>
&gt; &gt; +=C2=A0 if (relocatable)<br>
&gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (base_addr &gt; min_addr)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_multiboot_payload_eip +=3D base_=
addr - min_addr;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_multiboot_payload_eip -=3D min_a=
ddr - base_addr;<br>
&gt; &gt; +=C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt;<br>
&gt; Why is it relative to min_addr? Sounds like it should be just an offse=
t<br>
<br>
Ugh... IIRC, it has meaning but I forgot what. I will check it.<br>
However, this means that I must put comment here.<br></blockquote><div>=C2=
=A0</div><div>Is it possible that you have confused link address and minima=
l loading address? How is entry usually specified in ELF? How do you sugges=
t it should be done in mb headers?</div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; from base addr. What do ET_DYN files use?<br>
<br>
I will take a look.<br>
<br>
Daniel<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a114228329bb385052dc83511--

