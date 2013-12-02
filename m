Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VnZBN-0002qa-JI
	for mharc-grub-devel@gnu.org; Mon, 02 Dec 2013 14:29:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48188)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnZBJ-0002lv-Vd
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:29:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnZBH-0006Cm-Dw
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:29:21 -0500
Received: from mail-ie0-x22b.google.com ([2607:f8b0:4001:c03::22b]:44404)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VnZBH-0006CW-8o
	for grub-devel@gnu.org; Mon, 02 Dec 2013 14:29:19 -0500
Received: by mail-ie0-f171.google.com with SMTP id ar20so21185586iec.2
	for <grub-devel@gnu.org>; Mon, 02 Dec 2013 11:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=9v7/8jS6ec9Ujc7jM4QjZ4qSCjOlWg0rM9pXvPwS1ts=;
	b=GcbpxzPHNv9bAPChMrSu7x5OFUJ6RJkqeRURoOUfUZWRhJUQiWgnMfeZZ/kUXwWC9V
	HZS6oC/39k00afOSA3AUbPypiZ8qmDrFZg9h2c56la4IT8+noKkrA+oHJ84z5xoyjC/j
	NpmReNvd3EVSQAJfmTKZU0103mhdVnU36yWeE78UGLhE8YeYDABAA6xIkUUdD8cpZUX4
	jS+IX859UETxSs8FH6KaJxj4QM0Lpzitj36tLqFIvQoiP5pEegfd6dYwxslKit5fm8Bm
	Ks69QF2xC1wczWj9Gi2pqHkyyY0zGJYj9k+eVWkXo8XGUWxgir87tg1Z8PYZEa9w3gHn
	WPSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=9v7/8jS6ec9Ujc7jM4QjZ4qSCjOlWg0rM9pXvPwS1ts=;
	b=B7SDfnduk8wmxvEhceslQuVQbnrQxN9WcwQnPEt9t3yazWWI0EkkUhM1w9rIqBHwtx
	Kmam3gQoE2qwkOCmXsLE+EraqlEYWpweFobSJqvfO1QiBNggxwM1UHwPsp28FSo3hNI4
	EImg8XBl0EyxODjaLrM2DvXgdMX4O6kqDtQM4iqqURb8yXlsexl55el0oMO2PYbOCP8p
	U70BjLMtTVkI81wXSbXFfoxAoH6dcDRalbUa5aaEH8CL2r/I/XabixmReZRlOjOx0Ja6
	gRGU9OVEXWYsgaUSLq7/7QVJnZRmgAJe62QtGxiuyVoy6hrh/Q1d3SwihpJsBfb4Eo1R
	h5EA==
X-Gm-Message-State: ALoCoQn6+afuo0fMu04ZZdTRDlP4j6EaI16+Zu4INuNkdK6KWvbZ2Vy3CdmYgEsSnrf0KqNdBdT92elylTkJNhXKxm8c0BfNb8/hjytL2063F/abrpXXofqX/Gpp+noSy4jSvFjDksvnV7Y8yOR53ZHJAj+iob7nUrxn7f7GsE4Z1yk4OTUzty7ses7VYIrR/0d06klf+YZj
MIME-Version: 1.0
X-Received: by 10.50.62.3 with SMTP id u3mr19194290igr.49.1386012558564; Mon,
	02 Dec 2013 11:29:18 -0800 (PST)
Received: by 10.64.81.17 with HTTP; Mon, 2 Dec 2013 11:29:18 -0800 (PST)
In-Reply-To: <529CDD89.6050808@gmail.com>
References: <1386011595-14832-1-git-send-email-jonmccune@google.com>
	<529CDD89.6050808@gmail.com>
Date: Mon, 2 Dec 2013 11:29:18 -0800
Message-ID: <CADtfRCUWzD4RSzm3_DvYBPzkSOvRg-rsA0fDfUQ+51xTGwL0hg@mail.gmail.com>
Subject: Re: [PATCH v0] Make clear that passing --grub-mkimage to grub-install
	is not supported.
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bdc15e835fb3704ec923244
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::22b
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
X-List-Received-Date: Mon, 02 Dec 2013 19:29:23 -0000

--047d7bdc15e835fb3704ec923244
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 2, 2013 at 11:20 AM, Vladimir '=F6-coder/phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> On 02.12.2013 20:13, Jon McCune wrote:
> > A reasonable alternative would be to completely remove all traces
> > of --grub-mkimage, and simply have it fail like any other unrecognized
> > flag to grub-install, but this will not be as clear to those who may
> > go looking for what has happened to --grub-mkimage.
> >
> The reason for this option was to specify where grub-mkimage is located.
> Your ways of using it were unsupported interface abuses. I have never
> seen any script abusing grub-mkimage such way (that is other than yours).
>

Okay, nevermind this patch then.

-Jon

--047d7bdc15e835fb3704ec923244
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">On M=
on, Dec 2, 2013 at 11:20 AM, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenk=
o <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_bla=
nk">phcoder@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">On 02.12.2013 20:13, Jon M=
cCune wrote:<br>
&gt; A reasonable alternative would be to completely remove all traces<br>
&gt; of --grub-mkimage, and simply have it fail like any other unrecognized=
<br>
&gt; flag to grub-install, but this will not be as clear to those who may<b=
r>
&gt; go looking for what has happened to --grub-mkimage.<br>
&gt;<br>
</div>The reason for this option was to specify where grub-mkimage is locat=
ed.<br>
Your ways of using it were unsupported interface abuses. I have never<br>
seen any script abusing grub-mkimage such way (that is other than yours).<b=
r></blockquote><div><br></div><div>Okay, nevermind this patch then.</div><d=
iv><br></div><div>-Jon</div><div><br></div></div></div></div>

--047d7bdc15e835fb3704ec923244--

