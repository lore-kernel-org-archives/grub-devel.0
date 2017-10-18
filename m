Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1e4rkU-0001RP-Ow
	for mharc-grub-devel@gnu.org; Wed, 18 Oct 2017 13:03:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50056)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1e4rkS-0001PH-H5
	for grub-devel@gnu.org; Wed, 18 Oct 2017 13:03:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1e4rkR-0005an-Kc
	for grub-devel@gnu.org; Wed, 18 Oct 2017 13:03:16 -0400
Received: from mail-vk0-x231.google.com ([2607:f8b0:400c:c05::231]:46209)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1e4rkR-0005Yn-GY
	for grub-devel@gnu.org; Wed, 18 Oct 2017 13:03:15 -0400
Received: by mail-vk0-x231.google.com with SMTP id k123so3745052vkb.3
	for <grub-devel@gnu.org>; Wed, 18 Oct 2017 10:03:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=tQRUXNdnlGkm2LLRQhny/pD9L6BSlTQm8EjgBCgMPoY=;
	b=m/pSa772Qqe/HRoMTvT2+uJ9hBzlpuRhQc4mY9gFb0eF2s/gvuL8lIWimxY1NK9D7V
	VPRcb2phIslYsn78Od5qpZI5B1k4xX3HZntzq2NVu/VrJHsT0GAmej9N8PQ7HVte1A66
	FYFcH0d3nfAyrEJggyROcuNmKDjXrZgIYLZk6TpSQUWkPbubgOVKZ9OFG/M9tTJwtAfp
	NAU+jDe9c/QJdXW8qib2kcQ/QZ8OBfybv8iyIPfSsTBN3HcMfM66KnDdicd4RVnQiJNG
	ludsLbp9AlXqwVH2vX4M4DMvkAENWG0sn9L/2gQiLFmmKbdSx3SbuEb0h0mDei/IY59Z
	tyzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=tQRUXNdnlGkm2LLRQhny/pD9L6BSlTQm8EjgBCgMPoY=;
	b=d9KamzAX6igr39AoTCtO93iJmS+O/gP+mZC18YDbt9QvOXL0Esn4ezN+r2prYKuFaZ
	JUXASqFyHAFpNRYpSQED/I1cihUIfMC11H9WD6Ya7T63pulnkDHchfpUmkX41euPe9bZ
	XnI4gZz7cgzOu5N9tS8lsJAZgGGNEnGMUEGjGRhdRnoR2IdcSUjgj9JSMbr9kqBqbi2d
	vSlxWxI30X8fM5WVFt7/IpeckDV4schw/Le23QE1jRzy5hmyQLkeYGvPy7W7T5nFR1UB
	FAM6FdR8G95XxqFk6GPW6oZvIdFi1/BVwx1433vV+XCqeYMeYEl+ysuz9OfpY2jM59rN
	OqhA==
X-Gm-Message-State: AMCzsaV7fYxrVUpGx5q052ihVB7JkOdr97I4S9b4yxN45KwfyAv23FdT
	XBGI/knYvtWsfX/7wW/Zv1Z3RZjp+sTR591f0lg=
X-Google-Smtp-Source: ABhQp+QmvSUVa6OXmPtsQoR2mf+Fmvmx+zOVXWsNgyDemSRK4x9f0RPldVHA9FGRMbquOvXi8+cmkSKBcT8q5U9j6Dk=
X-Received: by 10.31.219.194 with SMTP id s185mr5953350vkg.12.1508346194830;
	Wed, 18 Oct 2017 10:03:14 -0700 (PDT)
MIME-Version: 1.0
References: <1508184672-164532-1-git-send-email-eric.snowberg@oracle.com>
	<CAEaD8JMmtoVXdVhooWv6DFkZxxeODyjE=-D1yRmscqgq=hakmw@mail.gmail.com>
	<CF489EC2-C22E-4964-B31F-6D849A7B53C1@oracle.com>
In-Reply-To: <CF489EC2-C22E-4964-B31F-6D849A7B53C1@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 18 Oct 2017 17:03:04 +0000
Message-ID: <CAEaD8JO8jOK5O+XaFSVKBKs4VTyGb7gxptfsb-CuZ4t7Zp4w0w@mail.gmail.com>
Subject: Re: [PATCH] ls: prevent double open
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="94eb2c07ad8a242bc5055bd53729"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c05::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Oct 2017 17:03:17 -0000

--94eb2c07ad8a242bc5055bd53729
Content-Type: text/plain; charset="UTF-8"

On Wed, Oct 18, 2017, 19:02 Eric Snowberg <eric.snowberg@oracle.com> wrote:

>
> > On Oct 18, 2017, at 10:32 AM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> >
> >
> >
> > On Mon, Oct 16, 2017, 22:11 Eric Snowberg <eric.snowberg@oracle.com>
> wrote:
> > Prevent a double open.  This can cause problems with some ieee1275
> > devices, causing the system to hang.  The double open can occur
> > as follows:
> > Why does it? Underlying firmware device should not be aware of how many
> times grub device is open. If it is and it causes bugs, then it's a bug in
> device driver
>
> Which device driver are you referring to?  The one in GRUB or Open
> Firmware?
>
In GRUB

>
>
>

--94eb2c07ad8a242bc5055bd53729
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Oct 18, 2017, 1=
9:02 Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.com">eric.sno=
wberg@oracle.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br=
>
&gt; On Oct 18, 2017, at 10:32 AM, Vladimir &#39;phcoder&#39; Serbinenko &l=
t;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com<=
/a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; On Mon, Oct 16, 2017, 22:11 Eric Snowberg &lt;<a href=3D"mailto:eric.s=
nowberg@oracle.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt; wrot=
e:<br>
&gt; Prevent a double open.=C2=A0 This can cause problems with some ieee127=
5<br>
&gt; devices, causing the system to hang.=C2=A0 The double open can occur<b=
r>
&gt; as follows:<br>
&gt; Why does it? Underlying firmware device should not be aware of how man=
y times grub device is open. If it is and it causes bugs, then it&#39;s a b=
ug in device driver<br>
<br>
Which device driver are you referring to?=C2=A0 The one in GRUB or Open Fir=
mware?<br></blockquote></div><div>In GRUB</div><div class=3D"gmail_quote"><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">
<br>
<br>
</blockquote></div>

--94eb2c07ad8a242bc5055bd53729--

