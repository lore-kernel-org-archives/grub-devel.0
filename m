Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LvP0O-0000L7-60
	for mharc-grub-devel@gnu.org; Sun, 19 Apr 2009 00:51:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LvP0M-0000Kl-8L
	for grub-devel@gnu.org; Sun, 19 Apr 2009 00:51:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LvP0H-0000KD-C7
	for grub-devel@gnu.org; Sun, 19 Apr 2009 00:51:45 -0400
Received: from [199.232.76.173] (port=55277 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LvP0H-0000K3-0L
	for grub-devel@gnu.org; Sun, 19 Apr 2009 00:51:41 -0400
Received: from rv-out-0708.google.com ([209.85.198.244]:59188)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1LvP0G-0002GA-4I
	for grub-devel@gnu.org; Sun, 19 Apr 2009 00:51:40 -0400
Received: by rv-out-0708.google.com with SMTP id f25so337376rvb.2
	for <grub-devel@gnu.org>; Sat, 18 Apr 2009 21:51:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=FLNdbq/LqC1fHDhMgMNGHrBrmO0sMjYpBRIr/xgxOD4=;
	b=f4/61NN+wPw6MZKaCaNlwYd1WSyudTlcf5afNAxkIAsEzfwsbJHw9KSVvYBgJ21tia
	tIRTIaUKqSYAdE3MNs/VMwaXvQbeC87qGCEj1UmCAd5gFxGr9pzqWZlAbw2lDAcGTNTF
	qW8/Vg7V4QVJMugiyPJrWYNWx1Mu06EmeGZMA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=XDzBaA3Rv3cy5MMV0bTZPXHbwhXulu3u9TyE0gljNoYLfw0q8U3ujP5aT2Ay0i49Gc
	CObexHxjqvydLhU5uQ3ZpzO6xml73za9Jz65XsP290kAGJIUY31Se1pecAFmwfC9OFxg
	4olkTpAy5qVPucRJEZdSphD/Tqc32N4r2LRpM=
MIME-Version: 1.0
Received: by 10.142.157.9 with SMTP id f9mr525672wfe.25.1240116698466; Sat, 18 
	Apr 2009 21:51:38 -0700 (PDT)
In-Reply-To: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
Date: Sun, 19 Apr 2009 14:51:38 +1000
Message-ID: <48f46e890904182151t55ad5e29sd7a280c62574ba40@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd2de464ac94d0467e12bf0
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Sun, 19 Apr 2009 04:51:46 -0000

--000e0cd2de464ac94d0467e12bf0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi,

Tested and works on Apple imac81 with Mac OSX 10.5, patch applied to r 2074

grub> hfspbless (hd0,3)/efi

Last login: Sun Apr 19 14:30:23 on console
im81:~ pxw$ bless --info /Volumes/hfsp
finderinfo[0]:     52 => Blessed System Folder is /Volumes/hfsp/efi
finderinfo[1]:      0 => No Blessed System File
finderinfo[2]:      0 => Open-folder linked list empty
finderinfo[3]:      0 => No OS 9 + X blessed 9 folder
finderinfo[4]:      0 => Unused field unset
finderinfo[5]:      0 => No OS 9 + X blessed X folder
64-bit VSDB volume id:  0x0F87F7680B9C5211
im81:~ pxw$

Now it just needs to bless the file in order to boot from grub.efi on Apple
EFI

hfspbless <DIRECTORY> <FILE>

This would be VERY useful, making grub.efi boot possible on Apple Mac
without needing Mac OSX or refit.

hfspbless is fine for a name


2009/4/19 Vladimir Serbinenko <phcoder@gmail.com>

> Hello, due to request by ams I wrote this. It's an analog of "bless"
> command available under OSX rewritten using grub2 fs functions and according
> to apple specification of hfs+ on-disk format. This command only update the
> blessed folder on a partition it doesn't change which drive is used for
> booting. The later will be a separate command. Also you can choose which
> volume to boot from by holding option key. Syntax:
> hfspbless <DIRECTORY>
> It works only on HFS+ volumes. Also due to the lack of hardware I wasn't
> unable to test this "in vivo"
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Cros (pxw)

--000e0cd2de464ac94d0467e12bf0
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div>Hi,</div><div><br></div><div>Tested and works on Apple imac81 with Mac=
 OSX 10.5, patch applied to r 2074</div><div><br></div><div>grub&gt; hfspbl=
ess (hd0,3)/efi</div><div><br></div><div>Last login: Sun Apr 19 14:30:23 on=
 console</div>
<div>im81:~ pxw$ bless --info /Volumes/hfsp=A0</div><div>finderinfo[0]: =A0=
 =A0 52 =3D&gt; Blessed System Folder is /Volumes/hfsp/efi</div><div>finder=
info[1]: =A0 =A0 =A00 =3D&gt; No Blessed System File</div><div>finderinfo[2=
]: =A0 =A0 =A00 =3D&gt; Open-folder linked list empty</div>
<div>finderinfo[3]: =A0 =A0 =A00 =3D&gt; No OS 9 + X blessed 9 folder</div>=
<div>finderinfo[4]: =A0 =A0 =A00 =3D&gt; Unused field unset</div><div>finde=
rinfo[5]: =A0 =A0 =A00 =3D&gt; No OS 9 + X blessed X folder</div><div>64-bi=
t VSDB volume id: =A00x0F87F7680B9C5211</div>
<div>im81:~ pxw$=A0</div><div><br></div><div>Now it just needs to bless the=
 file in order to boot from grub.efi on Apple EFI</div><div><br></div><div>=
hfspbless &lt;DIRECTORY&gt; &lt;FILE&gt;</div><div><br></div><div>This woul=
d be VERY useful, making grub.efi boot possible on Apple Mac without needin=
g Mac OSX or refit.</div>
<div><br></div><div>hfspbless is fine for a name</div><div><br></div><br><d=
iv class=3D"gmail_quote">2009/4/19 Vladimir Serbinenko <span dir=3D"ltr">&l=
t;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span><br>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;">
Hello, due to request by ams I wrote this. It&#39;s an analog of &quot;bles=
s&quot; command available under OSX rewritten using grub2 fs functions and =
according to apple specification of hfs+ on-disk format. This command only =
update the blessed folder on a partition it doesn&#39;t change which drive =
is used for booting. The later will be a separate command. Also you can cho=
ose which volume to boot from by holding option key. Syntax:<br>

hfspbless &lt;DIRECTORY&gt;<br>It works only on HFS+ volumes. Also due to t=
he lack of hardware I wasn&#39;t unable to test this &quot;in vivo&quot;<br=
><br>=A0<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>

--000e0cd2de464ac94d0467e12bf0--


