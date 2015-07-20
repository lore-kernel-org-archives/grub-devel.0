Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZHBQC-0005jJ-8n
	for mharc-grub-devel@gnu.org; Mon, 20 Jul 2015 09:47:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39856)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHBQA-0005gF-Ad
	for grub-devel@gnu.org; Mon, 20 Jul 2015 09:47:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHBQ9-0001uB-4v
	for grub-devel@gnu.org; Mon, 20 Jul 2015 09:47:54 -0400
Received: from mail-la0-x22a.google.com ([2a00:1450:4010:c03::22a]:34516)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZHBQ8-0001tO-T3
	for grub-devel@gnu.org; Mon, 20 Jul 2015 09:47:53 -0400
Received: by lahe2 with SMTP id e2so34929877lah.1
	for <grub-devel@gnu.org>; Mon, 20 Jul 2015 06:47:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=cvr0yGrnSszFlCXzCXPYTyMXOyJdCylpeIate73osdY=;
	b=QhDCnuP4hd5jHZUwL28adsOUI21yodIxJMQvOF0lf9I8Hs4/0Pasq/vM7hY7RB2yF/
	zur8Z+T6vWbZdzAWbPc3BDw9l+PLI6yVyLXuGz8koLFt196cwORXYMPODI90esJdfPzn
	NsqrGRdl0TwEHtwhBmAXMervi6tMATObxeS6WXSQk4cqm38taTnj6FTPCQN1ldl18yZn
	u7YRAe7CBj/pJRRjUTBOY8V00B1ocmiR6UYVg1LHdXQomJTe4jwOtRSoDdjGDx1U52lx
	XvKqpEYEgqhcXDKEsqbT2j6TKaOxiWEz1UNNEpJs11+A6HZnTiaOeDsMtNf7lKzeiY4w
	w4Qg==
MIME-Version: 1.0
X-Received: by 10.112.199.133 with SMTP id jk5mr28427961lbc.32.1437400071971; 
	Mon, 20 Jul 2015 06:47:51 -0700 (PDT)
Received: by 10.112.168.202 with HTTP; Mon, 20 Jul 2015 06:47:51 -0700 (PDT)
In-Reply-To: <55ACEBCF.9060200@vr-web.de>
References: <55ACEBCF.9060200@vr-web.de>
Date: Mon, 20 Jul 2015 16:47:51 +0300
Message-ID: <CAA91j0UDEVdLv8LZ5pM3jSmY7O3FYosYYhbmLFDqT4eBmnANyw@mail.gmail.com>
Subject: Re: Wimboot fails to get initrd data (probably regression)
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22a
Cc: bernhardu@vr-web.de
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
X-List-Received-Date: Mon, 20 Jul 2015 13:47:55 -0000

On Mon, Jul 20, 2015 at 3:38 PM, Bernhard =C3=9Cbelacker <bernhardu@vr-web.=
de> wrote:
>
>
>     @@ -213,6 +213,7 @@ grub_initrd_init (int argc, char *argv[],
>
>        if (newc)
>          {
>     +      initrd_ctx->size =3D ALIGN_UP (initrd_ctx->size, 4);
>            initrd_ctx->size +=3D ALIGN_UP (sizeof (struct newc_head)
>                                         + sizeof ("TRAILER!!!") - 1, 4);
>            free_dir (root);


But code already does exactly the same.

      initrd_ctx->size =3D ALIGN_UP (initrd_ctx->size, 4);
...
      else if (newc)
{
 initrd_ctx->size +=3D ALIGN_UP (sizeof (struct newc_head)
+ sizeof ("TRAILER!!!") - 1, 4);


>     @@ -290,7 +291,11 @@ grub_initrd_load (struct grub_linux_initrd_conte=
xt *initrd_ctx,
>            ptr +=3D cursize;
>          }
>        if (newc)
>     -    ptr =3D make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!") - =
1, 0, 0);
>     +    {
>     +      grub_memset (ptr, 0, ALIGN_UP_OVERHEAD (cursize, 4));
>     +      ptr +=3D ALIGN_UP_OVERHEAD (cursize, 4);
>     +      ptr =3D make_header (ptr, "TRAILER!!!", sizeof ("TRAILER!!!") =
- 1, 0, 0);
>     +    }
>        free_dir (root);
>        root =3D 0;
>        return GRUB_ERR_NONE;
>

Ditto. Could you make your failing initrd available?

