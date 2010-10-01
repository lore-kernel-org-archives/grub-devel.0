Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P1lcc-0003kM-Mr
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2010 15:50:22 -0400
Received: from [140.186.70.92] (port=37185 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P1kli-0001Ti-On
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:55:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1kld-0003U6-FD
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:55:40 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:42817)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <groknok@gmail.com>) id 1P1kld-0003Tk-Ar
	for grub-devel@gnu.org; Fri, 01 Oct 2010 14:55:37 -0400
Received: by iwn33 with SMTP id 33so6468196iwn.0
	for <grub-devel@gnu.org>; Fri, 01 Oct 2010 11:55:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=oM9QY0wp+GwnfgcEKNlnEW1/rNG6o1yP9aIbcIaQDbs=;
	b=WyjkMif4uQhlmP+tVuB9jutCp34Z6dr3nzy1gI6gPI6ODGEz58j6edNiXCGfJNJaPw
	3U1BnKBQaMEJXVEkCY1F2CwQJX5bZSjuIB71JWjmwYCKj9kq/FecRYH0k/x1PfJnsVX8
	Bf2a3Io4QvUZOQqJkHpIgD6c5GMwcXk8SdyNg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Ktw8zFAymcScjE4wbK59YOCh65/gYSzr/84zHZpQMnXmu9+MtOJszDIN9XZbzxcumK
	3O6mtnHjLWG8MaGH3yTRVKsGa71F1qfWexGDTHd6QJe/cFBkdlzT8l2MG7BwGRuOln5N
	mNRxUxLvbkmJpXyGoGmlI2n/B8v8m+o+owrDE=
MIME-Version: 1.0
Received: by 10.231.36.77 with SMTP id s13mr6018181ibd.190.1285959336050; Fri,
	01 Oct 2010 11:55:36 -0700 (PDT)
Received: by 10.231.183.75 with HTTP; Fri, 1 Oct 2010 11:55:34 -0700 (PDT)
In-Reply-To: <4CA61001.20803@earthlink.net>
References: <AANLkTinujimneCJbqm_zC_hY0wctJQZzF9BNigPybNfR@mail.gmail.com>
	<4CA5D0A0.70107@gmail.com>
	<AANLkTimhKexVM3fMoOOgPEXz1ZZsxJFhG_BE5svUEiJ5@mail.gmail.com>
	<4CA61001.20803@earthlink.net>
Date: Fri, 1 Oct 2010 19:55:34 +0100
Message-ID: <AANLkTiku+5o2WQA696CrV_p=Ocp4x2YdHofGgg14WV84@mail.gmail.com>
From: Piscium <groknok@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: jpeg image does not show in background
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Oct 2010 19:50:21 -0000

On 1 October 2010 17:44, BandiPat <magicpage91@earthlink.net> wrote:

> I don't think it's the monitor's resolution that you should be concerned
> with, but your graphics cards framebuffer. =A0Since the graphics card's e=
ngine
> hasn't been fully activated yet, you are relegated to the framebuffer onl=
y
> to display images. =A0Normally this will be 1280x1024 or smaller.

Well, 1920X1080 displays well with png with a file of 3.2 Mbytes.

> Have you tried a 1280x1024 size jpeg for your background image?

Following your suggestion I hacked grub.cfg to display 1280x1024. Then
I got two other images of this resolution, one png, one jpeg. The png
displayed well, the jpeg didn't.

At this point I thought that no jpeg could be displayed. To test this
hypothesis I started Gimp and created a basic jpeg, with some
scribbles with a red brush on a white background. The file was
obviously much smaller than the others I had tested, only 78 Kbytes.
This file displayed well.

The conclusion appears to be that the jpeg module in grub2 is very
fussy about the files that it displays. Note there was nothing special
about the files I wanted to display. The "green_mountains" was taken
from a blog, and the two 1280x1024 images were taken from the Gnome
Art website.

There is a file grub-core/video/readers/jpeg.c. It has plenty of debug
statements like:
    "grub_error (GRUB_ERR_BAD_FILE_TYPE, "jpeg: huffman decode fails");

Is there some easy way to read the text of these messages? (I have no
JTAG and my hardware does not support virtualization).

