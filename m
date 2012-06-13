Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SehfP-0000OT-O0
	for mharc-grub-devel@gnu.org; Wed, 13 Jun 2012 03:06:59 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34096)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1Seekr-0003Ym-JU
	for Grub-devel@gnu.org; Wed, 13 Jun 2012 00:00:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1Seekp-0003F8-Tl
	for Grub-devel@gnu.org; Wed, 13 Jun 2012 00:00:25 -0400
Received: from mail-gh0-f169.google.com ([209.85.160.169]:38880)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fangyanxiang@gmail.com>) id 1Seekp-0003Ep-NC
	for Grub-devel@gnu.org; Wed, 13 Jun 2012 00:00:23 -0400
Received: by ghrr18 with SMTP id r18so85601ghr.0
	for <Grub-devel@gnu.org>; Tue, 12 Jun 2012 21:00:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=oDPhWLW/NjT4B7S8wLyyq1YpJkC8QdfkJVibPWKcio4=;
	b=SIh49YVt/Pf9wEi+ryKa+adse0uU0RFs2wk+PJaA445+jggsLQaCgSl1COVXjFcV5N
	uS+iMjVy5sRGhLUe5IfOq0kdST58a6m7EES0VQCXYt6X+jvT1VeRJwB3bSOg+egjTdtI
	AFsqTw+ON9fXLd88m1svBZgIBOpyTOsuYGoOfz6jBQeGuuGirY4VityKjHFglDDJg0fz
	ot3mOggzYLd7uEl21gY+UHiSSkWzqcRX1r4ac6I+GrFR6CUPc9394yac9QD/kNn+sRTn
	Mhr/lrnZRVABJzwpesilRR1H1hOhxstSZ5iY/NMV6ixypSSEAi1Xu8SWvFSwGqgsTHq4
	Aqwg==
MIME-Version: 1.0
Received: by 10.50.182.231 with SMTP id eh7mr9716001igc.42.1339560020673; Tue,
	12 Jun 2012 21:00:20 -0700 (PDT)
Received: by 10.231.238.73 with HTTP; Tue, 12 Jun 2012 21:00:20 -0700 (PDT)
Date: Wed, 13 Jun 2012 12:00:20 +0800
Message-ID: <CADoB5KFaAsHLwcKZvJopybO1J9yP5QASpZFfYjTVsX1krxgvjQ@mail.gmail.com>
Subject: EHCI return GRUB_USB_ERR_TIMEOUT in grub_usb_device_initialize.
From: yanxiang fang <fangyanxiang@gmail.com>
To: christer@weinigel.se, Grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=14dae93406eb3004b704c2529faf
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.169
X-Mailman-Approved-At: Wed, 13 Jun 2012 03:06:56 -0400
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
X-List-Received-Date: Wed, 13 Jun 2012 04:00:26 -0000

--14dae93406eb3004b704c2529faf
Content-Type: text/plain; charset=ISO-8859-1

Hi, Vladimir Serbinenko.

I used the ehci driver in grub2. It got a error code
GRUB_USB_ERR_TIMEOUT when calling "grub_usb_device_initialize" (in
grub_usb_hub_add_dev). I have run it many times, and get the same
error code. Is this a bug?


Best regards.

Frank.

--14dae93406eb3004b704c2529faf
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<pre><pre>Hi, Vladimir Serbinenko.</pre><pre>I used the ehci driver in grub=
2. It got a error code GRUB_USB_ERR_TIMEOUT when calling &quot;grub_usb_dev=
ice_initialize&quot; (in grub_usb_hub_add_dev). I have run it many times, a=
nd get the same error code. Is this a bug?</pre>
<pre><br></pre><pre>Best regards.</pre><pre>Frank.</pre>
</pre>

--14dae93406eb3004b704c2529faf--

