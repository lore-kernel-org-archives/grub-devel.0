Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NDN1S-00008D-VA
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2009 13:55:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NDN1P-00007m-9E
	for grub-devel@gnu.org; Wed, 25 Nov 2009 13:55:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NDN1J-00006m-QZ
	for grub-devel@gnu.org; Wed, 25 Nov 2009 13:55:22 -0500
Received: from [199.232.76.173] (port=49069 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NDN1J-00006Y-IZ
	for grub-devel@gnu.org; Wed, 25 Nov 2009 13:55:17 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:37027 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NDN1J-0000Vi-4V
	for grub-devel@gnu.org; Wed, 25 Nov 2009 13:55:17 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NDN1F-0005ZG-TF
	for grub-devel@gnu.org; Wed, 25 Nov 2009 19:55:14 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NDN1F-0001Iw-Cd
	for grub-devel@gnu.org; Wed, 25 Nov 2009 19:55:13 +0100
Date: Wed, 25 Nov 2009 19:55:13 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091125185513.GA4997@thorin>
References: <20091122235013.GA12142@pina.cat> <20091123120412.GE25009@thorin>
	<20091125000812.GA30522@pina.cat> <20091125003059.GA31362@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091125003059.GA31362@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettextize normal/menu_text.c (print_timeout)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Nov 2009 18:55:23 -0000

On Wed, Nov 25, 2009 at 12:30:59AM +0000, Carles Pina i Estany wrote:
> BTW, I left spaces on the left of lot of strings. In my opinion I would
> delete it and call print_spaces(3);. Fine? (or call grub_printf ("   ");
> ).

Yes.

> -      grub_printf ("\n\
> +      grub_printf (_("\
>        Minimum Emacs-like screen editing is supported. TAB lists\n\
>        completions. Press Ctrl-x to boot, Ctrl-c for a command-line\n\
> -      or ESC to return menu.");
> +      or ESC to return menu."));

These are still not right.  We can't have newlines in the middle of a
translatable string.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


