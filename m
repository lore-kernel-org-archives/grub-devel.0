Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RSmYe-000200-1L
	for mharc-grub-devel@gnu.org; Tue, 22 Nov 2011 04:22:28 -0500
Received: from eggs.gnu.org ([140.186.70.92]:46840)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RSmYb-0001xr-ME
	for grub-devel@gnu.org; Tue, 22 Nov 2011 04:22:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RSmYY-0006Yx-M1
	for grub-devel@gnu.org; Tue, 22 Nov 2011 04:22:25 -0500
Received: from mail-pz0-f47.google.com ([209.85.210.47]:55889)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <the.ridikulus.rat@gmail.com>) id 1RSmYY-0006YO-A3
	for grub-devel@gnu.org; Tue, 22 Nov 2011 04:22:22 -0500
Received: by pzk1 with SMTP id 1so15726808pzk.6
	for <grub-devel@gnu.org>; Tue, 22 Nov 2011 01:22:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type; bh=d/HDgJF6GRN9EfV04plvzdRFQ30bPGJvshu1apxGfb8=;
	b=S1nRBsriVn/7ctpnnuQNXdiQ6PRjeIVH9DjKiP1hQzHNvu9KEUAzbbvZyOx06I5+TB
	K3YJdGbi02HylReelAnkUO0AlZ0ER8P0d46eeL0DrPV88z+fAEeWSaZmr/gmYXCV6NqO
	WtSNFSaW2QGekDaDPeKd3nK1v8R30MF7XqRcQ=
Received: by 10.68.122.169 with SMTP id lt9mr39157206pbb.114.1321953740088;
	Tue, 22 Nov 2011 01:22:20 -0800 (PST)
MIME-Version: 1.0
Received: by 10.142.50.17 with HTTP; Tue, 22 Nov 2011 01:21:58 -0800 (PST)
In-Reply-To: <alpine.GSO.2.00.1110261522140.445683@oretfbsg>
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
	<loom.20111013T232741-512@post.gmane.org>
	<CAMPnHXxjWP1kes0W9_1CO8LcBxyABnH1pLwSyV51oossP6WV+A@mail.gmail.com>
	<alpine.GSO.2.00.1110261347260.445683@oretfbsg>
	<CAMPnHXyks35BPNSbBMjE8Y=bknGOO04mE1i=iLJPRtM2JsUs4A@mail.gmail.com>
	<4EA875C0.3010803@gmail.com>
	<alpine.GSO.2.00.1110261407060.445683@oretfbsg>
	<4EA87832.3000909@gmail.com>
	<alpine.GSO.2.00.1110261417450.445683@oretfbsg>
	<4EA87EC3.7080701@gmail.com>
	<alpine.GSO.2.00.1110261522140.445683@oretfbsg>
From: Keshav P R <the.ridikulus.rat@gmail.com>
Date: Tue, 22 Nov 2011 14:51:58 +0530
Message-ID: <CAMPnHXwUX+VL4-SWYjpeectsVmxZR2viTQpkK-yqHR2vqUuq2A@mail.gmail.com>
Subject: Re: Add prefix option to grub-mkconfig
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=e89a8f642d3816634e04b24f5747
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.47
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
X-List-Received-Date: Tue, 22 Nov 2011 09:22:26 -0000

--e89a8f642d3816634e04b24f5747
Content-Type: multipart/alternative; boundary=e89a8f642d3816634b04b24f5745

--e89a8f642d3816634b04b24f5745
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Thu, Oct 27, 2011 at 03:53, Seth Goldberg <seth.goldberg@oracle.com>wrot=
e:

>
> Quoting Vladimir '=CF=86-coder/phcoder' Serbinenko, who wrote the followi=
ng
> on...:
>
>  prefix will be "X". Just on runtime it will add platform to it when
>> loading modules and .lst (but not locale, themes and grub.cfg)
>>
>
>  Sorry -- prefix is the wrong term.  It is interesting that you're going
> beyond what I thought, though; I thought you were just going to do what
> grub-mkrescue did by creating the platform subdirs and putting grub.cfg i=
n
> there that does platform-specific stuff then sources ../grub.cfg;  I thin=
k
> that was a good approach, since you ended up with the generic entries in
> the ../grub.cfg file and platform-specific goodness in the platform dirs.
>


For now can you please check-in
grub-mkconfig-Use_outside_GRUB_PREFIX_if_defined.patch (file attached). I
can't think of any other way more simple than this. For usage like (as root=
)

  # GRUB_PREFIX=3D"/boot/efi/efi/grub" grub-mkconfig -o
/boot/efi/efi/grub/grub.cfg

This is definitely not the best or the long-term solution but for now this
will suffice (till the actual option to be used is decided). Thanks in
advance.

Regards.

Keshav

--e89a8f642d3816634b04b24f5745
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">On Thu, Oct 27, 2011 at 03:53, Seth Goldberg <sp=
an dir=3D"ltr">&lt;<a href=3D"mailto:seth.goldberg@oracle.com">seth.goldber=
g@oracle.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;">

<div class=3D"im">
<br>
Quoting Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko, who wrote the f=
ollowing on...:<br>
<br>
</div><div class=3D"im"><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

prefix will be &quot;X&quot;. Just on runtime it will add platform to it wh=
en<br>
loading modules and .lst (but not locale, themes and grub.cfg)<br>
</blockquote>
<br></div>
 =C2=A0Sorry -- prefix is the wrong term. =C2=A0It is interesting that you&=
#39;re going beyond what I thought, though; I thought you were just going t=
o do what grub-mkrescue did by creating the platform subdirs and putting gr=
ub.cfg in there that does platform-specific stuff then sources ../grub.cfg;=
 =C2=A0I think that was a good approach, since you ended up with the generi=
c entries in the ../grub.cfg file and platform-specific goodness in the pla=
tform dirs.<span class=3D"HOEnZb"><font color=3D"#888888"><br>


</font></span>=C2=A0</blockquote><div><br>For now can you please check-in g=
rub-mkconfig-Use_outside_GRUB_PREFIX_if_defined.patch (file attached). I ca=
n&#39;t think of any other way more simple than this. For usage like (as ro=
ot)<br>

<br>=C2=A0 # GRUB_PREFIX=3D&quot;/boot/efi/efi/grub&quot; grub-mkconfig -o =
/boot/efi/efi/grub/grub.cfg <br><br>This is definitely not the best or the =
long-term solution but for now this will suffice (till the actual option to=
 be used is decided). Thanks in advance.<br>

<br>Regards.<br><br>Keshav<br></div></div>

--e89a8f642d3816634b04b24f5745--
--e89a8f642d3816634e04b24f5747
Content-Type: text/x-patch; charset=US-ASCII; 
	name="grub-mkconfig-Use_outside_GRUB_PREFIX_if_defined.patch"
Content-Disposition: attachment; 
	filename="grub-mkconfig-Use_outside_GRUB_PREFIX_if_defined.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_gvap0m1q0

Y29tbWl0IGU3NDRmZTQ1ZGMwZjM0OTE1NmQ5MmIzNzM0OTYxOWNmYmFlYzhmMmYKQXV0aG9yOiBL
ZXNoYXYgUCBSIDx0aGUucmlkaWt1bHVzLnJhdEBnbWFpbC5jb20+CkRhdGU6ICAgVHVlIE5vdiAy
MiAxNDozOTo1NCAyMDExICswNTMwCgogICAgZ3J1Yi1ta2NvbmZpZzogVXNlIG91dHNpZGUgR1JV
Ql9QUkVGSVggaWYgZGVmaW5lZAoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbiBi
L3V0aWwvZ3J1Yi1ta2NvbmZpZy5pbgppbmRleCBlMzE3Mjc5Li5hMjI5ODExIDEwMDY0NAotLS0g
YS91dGlsL2dydWItbWtjb25maWcuaW4KKysrIGIvdXRpbC9ncnViLW1rY29uZmlnLmluCkBAIC00
MCw3ICs0MCw5IEBAIGdydWJfbWtkZXZpY2VtYXA9JHtzYmluZGlyfS9gZWNobyBncnViLW1rZGV2
aWNlbWFwIHwgc2VkICIke3RyYW5zZm9ybX0iYAogZ3J1Yl9wcm9iZT0ke3NiaW5kaXJ9L2BlY2hv
IGdydWItcHJvYmUgfCBzZWQgIiR7dHJhbnNmb3JtfSJgCiBncnViX3NjcmlwdF9jaGVjaz0iJHti
aW5kaXJ9L2BlY2hvIGdydWItc2NyaXB0LWNoZWNrIHwgc2VkICIke3RyYW5zZm9ybX0iYCIKIAot
R1JVQl9QUkVGSVg9YGVjaG8gJy9AYm9vdGRpcm5hbWVAL0BncnViZGlybmFtZUAnIHwgc2VkICJz
LC8vKiwvLGciYAoraWYgdGVzdCAteiAiJHtHUlVCX1BSRUZJWH0iOyB0aGVuCisgICAgR1JVQl9Q
UkVGSVg9YGVjaG8gJy9AYm9vdGRpcm5hbWVAL0BncnViZGlybmFtZUAnIHwgc2VkICJzLC8vKiwv
LGciYAorZmkKIAogIyBVc2FnZTogdXNhZ2UKICMgUHJpbnQgdGhlIHVzYWdlLgo=
--e89a8f642d3816634e04b24f5747--

