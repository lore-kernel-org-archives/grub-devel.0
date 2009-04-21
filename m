Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lw5iU-0002UU-Kx
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 22:28:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lw5iT-0002UP-5p
	for grub-devel@gnu.org; Mon, 20 Apr 2009 22:28:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lw5iN-0002UB-Pv
	for grub-devel@gnu.org; Mon, 20 Apr 2009 22:28:07 -0400
Received: from [199.232.76.173] (port=46791 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lw5iN-0002U8-Jx
	for grub-devel@gnu.org; Mon, 20 Apr 2009 22:28:03 -0400
Received: from wf-out-1314.google.com ([209.85.200.171]:41004)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1Lw5iN-0008Sr-4S
	for grub-devel@gnu.org; Mon, 20 Apr 2009 22:28:03 -0400
Received: by wf-out-1314.google.com with SMTP id 23so2004157wfg.24
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 19:28:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=rEriXUzxZb5br8QQMzpN7pOyK+RWuOm5tdBHNoAXuVE=;
	b=MPpeee6z1ipGHvecIMo1qIfUN2DQ1O1zJ/C7HWzP/aeBpyd2ZzKKGmfSLhSJXgvQdj
	heK/GoV1EjEJkqdvtz9AcNjslhyXYj2P7Mne6RPVzH79rCc5Q5vP4kQ5X7s/g1lualxE
	/yreKEESdZ9QS32kZJtr4Cq3ARaPFY8ScsYbc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=k9q6CskX1zWH1+ckqXPCOoz0jcUUv3wonCD5xQsfyk+2D5sJnQkgT3E1Q7bNcxAdeV
	pRFKQOmPltacPDna4l8Gxcw3CBUzbtrI0PJRN1kmNlEVV085eJGvPsRxZvTT59J39MLu
	WBaojSQ4A8MKRSjBzxnzJSbRlcFgonKzr/UMU=
MIME-Version: 1.0
Received: by 10.142.200.3 with SMTP id x3mr1547099wff.180.1240280882332; Mon, 
	20 Apr 2009 19:28:02 -0700 (PDT)
In-Reply-To: <d7ead6de0904200452g11ba0d1fpb17bfc3a835ac7f6@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
	<48f46e890904182151t55ad5e29sd7a280c62574ba40@mail.gmail.com>
	<d7ead6de0904190350k385a507al76d5211fed3db832@mail.gmail.com>
	<48f46e890904190626l78773fdbp17f4ddd18566cdec@mail.gmail.com>
	<d7ead6de0904190714n67079392g4b4e7b085d393f8d@mail.gmail.com>
	<48f46e890904190830m3d23f7dqdbdf0227a9f580cf@mail.gmail.com>
	<d7ead6de0904191305v102f05e2td359c9e33f2a307e@mail.gmail.com>
	<48f46e890904200217x2a6b791eh2598e74cab5d4b52@mail.gmail.com>
	<d7ead6de0904200452g11ba0d1fpb17bfc3a835ac7f6@mail.gmail.com>
Date: Tue, 21 Apr 2009 12:28:02 +1000
Message-ID: <48f46e890904201928m349fd7depba9d53a4aa19bdeb@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd2583069c76804680765ac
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
X-List-Received-Date: Tue, 21 Apr 2009 02:28:09 -0000

--000e0cd2583069c76804680765ac
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

My reply was delayed by network going down.

On Mon, Apr 20, 2009 at 9:52 PM, Vladimir Serbinenko <phcoder@gmail.com>wrote:

>
>
>>
> The bootable cd can have both eltorito (bios) and grub2.efi
>

I like the grub.efi CD.


> But what happens if you do something like:
> blessed folder -> /test1 contains boot.efi
> blessed file -> /test2/grub2.efi
>

grub.efi wins.

We have this -  (not exactly as above )

/Volumes/hfsp/boot.efi
/Volumes/hfsp/efi/test/grub523.efi

im81:~ pxw$ bless --info /Volumes/hfsp
finderinfo[0]:      2 => Blessed System Folder is /Volumes/hfsp/
finderinfo[1]:   8256 => Blessed System File is
/Volumes/hfsp/efi/test/grub523.efi
finderinfo[2]:      0 => Open-folder linked list empty
finderinfo[3]:      0 => No OS 9 + X blessed 9 folder
finderinfo[4]:      0 => Unused field unset
finderinfo[5]:      2 => OS X blessed folder is /Volumes/hfsp/
64-bit VSDB volume id:  0x0F87F7680B9C5211

Apple Option restart shows the EFI boot icon, this boots grub523.efi,


Cros (pxw)

--000e0cd2583069c76804680765ac
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

My reply was delayed by network going down.<br><br><div class=3D"gmail_quot=
e">On Mon, Apr 20, 2009 at 9:52 PM, Vladimir Serbinenko <span dir=3D"ltr">&=
lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span> wr=
ote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex;"><br><div class=3D"gmail_quote"><div class=
=3D"im"><blockquote class=3D"gmail_quote" style=3D"border-left:1px solid rg=
b(204, 204, 204);margin:0pt 0pt 0pt 0.8ex;padding-left:1ex">
<div class=3D"gmail_quote"><div><div>=A0</div></div></div></blockquote></di=
v><div>The bootable cd can have both eltorito (bios) and grub2.efi=A0</div>=
</div></blockquote><div><br></div><div>I like the grub.efi CD.<br></div><di=
v>
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex;"><div class=3D"gmail_quote"><div>Bu=
t what happens if you do something like:</div><div>blessed folder -&gt; /te=
st1 contains boot.efi <br>
blessed file -&gt; /test2/grub2.efi</div></div></blockquote><div><br></div>=
<div><div>grub.efi wins.</div><div><br></div><div>We have this - =A0(not ex=
actly as above )</div><div><br></div><div>/Volumes/hfsp/boot.efi</div><div>
/Volumes/hfsp/efi/test/grub523.efi</div><div><br></div><div>im81:~ pxw$ ble=
ss --info /Volumes/hfsp=A0</div><div>finderinfo[0]: =A0 =A0 =A02 =3D&gt; Bl=
essed System Folder is /Volumes/hfsp/</div><div>finderinfo[1]: =A0 8256 =3D=
&gt; Blessed System File is /Volumes/hfsp/efi/test/grub523.efi</div>
<div>finderinfo[2]: =A0 =A0 =A00 =3D&gt; Open-folder linked list empty</div=
><div>finderinfo[3]: =A0 =A0 =A00 =3D&gt; No OS 9 + X blessed 9 folder</div=
><div>finderinfo[4]: =A0 =A0 =A00 =3D&gt; Unused field unset</div><div>find=
erinfo[5]: =A0 =A0 =A02 =3D&gt; OS X blessed folder is /Volumes/hfsp/</div>
<div>64-bit VSDB volume id: =A00x0F87F7680B9C5211</div><div><br></div><div>=
Apple Option restart shows the EFI boot icon, this boots grub523.efi,=A0</d=
iv><div><br></div></div><div>=A0</div></div>Cros (pxw)<br><br><br>

--000e0cd2583069c76804680765ac--


