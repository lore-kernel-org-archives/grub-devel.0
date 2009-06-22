Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIeJv-0002v4-0P
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 03:52:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIeJq-0002tj-TV
	for grub-devel@gnu.org; Mon, 22 Jun 2009 03:51:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIeJm-0002rT-5e
	for grub-devel@gnu.org; Mon, 22 Jun 2009 03:51:58 -0400
Received: from [199.232.76.173] (port=51323 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIeJl-0002rG-TB
	for grub-devel@gnu.org; Mon, 22 Jun 2009 03:51:53 -0400
Received: from mail-ew0-f220.google.com ([209.85.219.220]:65261)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jeff38330@gmail.com>) id 1MIeJl-0003OC-BK
	for grub-devel@gnu.org; Mon, 22 Jun 2009 03:51:53 -0400
Received: by ewy20 with SMTP id 20so1207513ewy.42
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 00:51:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=oSirgWu8KkNb6OK0gGf4AjxGD59wnDHZLkE5TIsWgec=;
	b=nofQ+O25rV4pmV/3xlk8NzOcH03UfeMTEvM7vxPyqgBFfzJBeAiN0BhoBt9MyK3x68
	KvpQ1nkyjRfSl/6v5z99gXM4oaOUv3KaypvsndcutMRG9GmPuLRi+1QAAdMQ/S2J/gvt
	GUG5VDew37zz3N4Scqqyp/3Xg6/19f0ScQPo0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=H4HBi7Mu2mNYSThPxv0WAtHUZV/j14UC21WKbkAszguOnL2hrk1eZOPdkVuPa3GBpx
	JR/dpVoBWG5+lbZViRI2XlsGW6/3iywEfAhArr9FeVC0/AFek16mQUmRi6xLcB7wY++O
	Vif0bukChHDll4Q4hJFruIlJdo8MM1ppBcFCE=
MIME-Version: 1.0
Received: by 10.210.59.14 with SMTP id h14mr6917257eba.63.1245657110731; Mon, 
	22 Jun 2009 00:51:50 -0700 (PDT)
In-Reply-To: <1245400880.2496.6.camel@wangji-YellowFlagPc>
References: <1245400880.2496.6.camel@wangji-YellowFlagPc>
Date: Mon, 22 Jun 2009 09:51:50 +0200
Message-ID: <b9b840e10906220051r1d41e678pc3c6be2854800671@mail.gmail.com>
From: jeff jeff <jeff38330@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be62898ddc1046ceb259f
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub2 debugging with gdb
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 22 Jun 2009 07:51:59 -0000

--0015174be62898ddc1046ceb259f
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

thank you.
but what i need also is the gdb stub to debug over serial. do you know where
i could find the right one to apply onlatest svn?
thx
-jf


On Fri, Jun 19, 2009 at 10:41 AM, wangji <hoan@wanadoo.fr> wrote:

> I have put the L Kundrak 's patches for grub2-gdb adjusted to svn
> revision -due to genmk.rb changes. It works well with qemu -s , for
> stepping into modules ...hello !
>  http://wjhowto.googlepages.com/grub2-r2300-2340-elfgdb.patch
>
> older svn are there too
> http://wjhowto.googlepages.com/grub2-r1742-2050-elfgdb.patch
> http://wjhowto.googlepages.com/grub2-r2236-2250-elfgdb.patch
> http://wjhowto.googlepages.com/grub2-r2260-2281-elfgdb.patch
>
>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0015174be62898ddc1046ceb259f
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

thank you.<br>but what i need also is the gdb stub to debug over serial. do=
 you know where i could find the right one to apply onlatest svn?<br>thx<br=
>-jf<br><br><br><div class=3D"gmail_quote">On Fri, Jun 19, 2009 at 10:41 AM=
, wangji <span dir=3D"ltr">&lt;<a href=3D"mailto:hoan@wanadoo.fr">hoan@wana=
doo.fr</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">I have put the L =
Kundrak &#39;s patches for grub2-gdb adjusted to svn<br>
revision -due to genmk.rb changes. It works well with qemu -s , for<br>
stepping into modules ...hello !<br>
=A0<a href=3D"http://wjhowto.googlepages.com/grub2-r2300-2340-elfgdb.patch"=
 target=3D"_blank">http://wjhowto.googlepages.com/grub2-r2300-2340-elfgdb.p=
atch</a><br>
<br>
older svn are there too<br>
<a href=3D"http://wjhowto.googlepages.com/grub2-r1742-2050-elfgdb.patch" ta=
rget=3D"_blank">http://wjhowto.googlepages.com/grub2-r1742-2050-elfgdb.patc=
h</a><br>
<a href=3D"http://wjhowto.googlepages.com/grub2-r2236-2250-elfgdb.patch" ta=
rget=3D"_blank">http://wjhowto.googlepages.com/grub2-r2236-2250-elfgdb.patc=
h</a><br>
<a href=3D"http://wjhowto.googlepages.com/grub2-r2260-2281-elfgdb.patch" ta=
rget=3D"_blank">http://wjhowto.googlepages.com/grub2-r2260-2281-elfgdb.patc=
h</a><br>
<br>
<br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--0015174be62898ddc1046ceb259f--


