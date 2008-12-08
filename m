Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L9k0B-0005Kq-Cx
	for mharc-grub-devel@gnu.org; Mon, 08 Dec 2008 12:34:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L9k0A-0005Kh-2O
	for grub-devel@gnu.org; Mon, 08 Dec 2008 12:34:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L9k08-0005KV-JZ
	for grub-devel@gnu.org; Mon, 08 Dec 2008 12:34:32 -0500
Received: from [199.232.76.173] (port=41282 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L9k08-0005KS-F3
	for grub-devel@gnu.org; Mon, 08 Dec 2008 12:34:32 -0500
Received: from yx-out-1718.google.com ([74.125.44.153]:19617)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jdshewey@gmail.com>) id 1L9k08-0006xx-0z
	for grub-devel@gnu.org; Mon, 08 Dec 2008 12:34:32 -0500
Received: by yx-out-1718.google.com with SMTP id 34so508727yxf.66
	for <grub-devel@gnu.org>; Mon, 08 Dec 2008 09:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type:references;
	bh=jUfmw8YqFRDdd3oK33/TojIgJ7FZe/+vHcQMyXtP0sM=;
	b=HlvACe32ovCDD0tQW0qxUJAGfYggeVS3MrAfU3tjpxp2GHsmyPzMqg0DZlaoJejOnq
	Lg123CIke1CsL1srzynZh5/daDbVlf7xskClxYmQyJxrJw+nYb6WLznbhDMqSJ0awVgZ
	MnUCJ3fdIP4M8tKW4jucxHZGDa43WJy3yhyg0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:references;
	b=w0z99uaXa2MOimYJcnioIAf94GMLELNcDcrKYdG7En7Nt4zR2HOoavzzFQz966Mr93
	VQHydnYmd03nv6I4jnzGM/VqiAkfhzR092z4bpS0ofsOrMLk2g8iyfcLyKeNLXkaEMKv
	oYQByN7IWOraITWh9yCwcH31zAKoww/BoSpJ8=
Received: by 10.142.199.10 with SMTP id w10mr1584924wff.32.1228757670881;
	Mon, 08 Dec 2008 09:34:30 -0800 (PST)
Received: by 10.142.174.2 with HTTP; Mon, 8 Dec 2008 09:34:30 -0800 (PST)
Message-ID: <da3a2a260812080934n3f353197q7d815b1656e432fd@mail.gmail.com>
Date: Mon, 8 Dec 2008 12:34:30 -0500
From: "James Shewey" <jdshewey@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <493D5962.8090402@nic.fi>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_49899_412897.1228757670892"
References: <493d1565.4403be0a.0a23.ffffefb8@mx.google.com>
	<493D5962.8090402@nic.fi>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: configure fail for grub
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
X-List-Received-Date: Mon, 08 Dec 2008 17:34:34 -0000

------=_Part_49899_412897.1228757670892
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

This is what I used (64 bit ubuntu trying to compile grub2 latest SVN [at
the time, that was about 2 mos ago]) to compile (which resulted in this
error). I had to compile on 32 bit to get it to work. I compiled on 32 bit
because I either read it on the mailing list or was told that in the IRC
channel at the time. But if it should work... Try compiling it with the
latest version of SVN and see what happens. If it still doesn't work, see i=
f
you can work with the devs here to figure out why it is not working.

Regards,

James

On Mon, Dec 8, 2008 at 12:29 PM, Vesa J=E4=E4skel=E4inen <chaac@nic.fi> wro=
te:

> James Shewey wrote:
> > Grub will not currently compile on 64 bit distros. Try compiling with a
> 32 bit live cd or a 32 bit VM (you can try virtualbox.org for this) and
> then copying the requisite files to the 64 bit OS.
>
> I compile GRUB 2 SVN always on 64 bit Ubuntu...
>
> So please try with SVN version.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_49899_412897.1228757670892
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

This is what I used (64 bit ubuntu trying to compile grub2 latest SVN [at t=
he time, that was about 2 mos ago]) to compile (which resulted in this erro=
r). I had to compile on 32 bit to get it to work. I compiled on 32 bit beca=
use I either read it on the mailing list or was told that in the IRC channe=
l at the time. But if it should work... Try compiling it with the latest ve=
rsion of SVN and see what happens. If it still doesn&#39;t work, see if you=
 can work with the devs here to figure out why it is not working.<br>
<br>Regards,<br><br>James<br><br><div class=3D"gmail_quote">On Mon, Dec 8, =
2008 at 12:29 PM, Vesa J=E4=E4skel=E4inen <span dir=3D"ltr">&lt;<a href=3D"=
mailto:chaac@nic.fi">chaac@nic.fi</a>&gt;</span> wrote:<br><blockquote clas=
s=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); margi=
n: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
James Shewey wrote:<br>
&gt; Grub will not currently compile on 64 bit distros. Try compiling with =
a 32 bit live cd or a 32 bit VM (you can try <a href=3D"http://virtualbox.o=
rg" target=3D"_blank">virtualbox.org</a> for this) and then copying the req=
uisite files to the 64 bit OS.<br>

<br>
I compile GRUB 2 SVN always on 64 bit Ubuntu...<br>
<br>
So please try with SVN version.<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

------=_Part_49899_412897.1228757670892--


