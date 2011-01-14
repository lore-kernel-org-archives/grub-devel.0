Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PdXwG-0003Pp-7Y
	for mharc-grub-devel@gnu.org; Thu, 13 Jan 2011 19:54:48 -0500
Received: from [140.186.70.92] (port=41934 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PdXwE-0003Pa-6o
	for grub-devel@gnu.org; Thu, 13 Jan 2011 19:54:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mttza1@gmail.com>) id 1PdXwD-0004FK-27
	for grub-devel@gnu.org; Thu, 13 Jan 2011 19:54:46 -0500
Received: from mail-qy0-f169.google.com ([209.85.216.169]:35414)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mttza1@gmail.com>) id 1PdXwC-0004FF-Vw
	for grub-devel@gnu.org; Thu, 13 Jan 2011 19:54:45 -0500
Received: by qyk7 with SMTP id 7so5550248qyk.0
	for <multiple recipients>; Thu, 13 Jan 2011 16:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:date:message-id:subject:from:to
	:content-type; bh=qZ3zPPCHmY3OjGwy2k3XPtFKsAuas/9Z3nLEG8y3nD4=;
	b=PpuKZ2IYXzaI/F1p6GiSK0D/aJY+hyblxUTAJYo2310zJZnwN2kDy1ZSpcIUuA+WBx
	agjs9peCQ0WHcAavfeb9k79VxWZz8/bFjORht7bzWU5KIHT7vmNeqFVENdbajX40ST8m
	THOZwR85OHmsb2uvDm/NrG5tI/vzr1LiFVhZo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=rpIkUyL9SOXVtx0264IRdvxgI19NGK8Cc1lg0TyMbLieGa0CAi/FYVOXMr2zQmggUG
	JacPS5B06RBn4g3qxkmY5QidsuZsKsIenVuqB2koheKW+vFrkLJVqbO5gKp2OqV11nfq
	MYyht3ZNGIcLsSjOfiTUTxy9ma3MjooxnD51Q=
MIME-Version: 1.0
Received: by 10.224.2.79 with SMTP id 15mr78343qai.177.1294966483647; Thu, 13
	Jan 2011 16:54:43 -0800 (PST)
Received: by 10.220.168.200 with HTTP; Thu, 13 Jan 2011 16:54:43 -0800 (PST)
Date: Fri, 14 Jan 2011 00:54:43 +0000
Message-ID: <AANLkTik2ggAQF0RFkD=K1BdAODuGe2qwt3b+WZ-s23qq@mail.gmail.com>
From: Matt Sturgeon <mttza1@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>, grub-help@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: Bugs in GfxMenu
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
X-List-Received-Date: Fri, 14 Jan 2011 00:54:47 -0000

Hi, as demonstrated by the attatched screenshots, the following key
undesireble behaviour is beeing displayed by gfxmenu in GRUB 1.99:

* No icons are beeing printed for Ubuntu (probobly all Operating Systems)
* The selected pixmap is beeing drawn at a larger scale than the Boot Menu.
* The boxes with pixmaps (Selected, Boot Menu and Terminal) should
draw all content within the '_c.png' pixmap, as this is the center or
"content" area or the pixmap - this is mainly noticed in the terminal,
as the contend is printed OVER the north ('_n.png') pixmap.
*  The Terminal prints a black background, even though the '_c.png' is
designed to be used as the content-background.

Thanks for the good work.

