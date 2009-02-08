Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LVxxJ-0007zu-Lq
	for mharc-grub-devel@gnu.org; Sat, 07 Feb 2009 19:55:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LVxxI-0007zp-5L
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:55:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LVxxG-0007zc-8n
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:55:27 -0500
Received: from [199.232.76.173] (port=38273 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LVxxG-0007zZ-2h
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:55:26 -0500
Received: from aybabtu.com ([69.60.117.155]:42360)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1LVxxF-00069k-Lr
	for grub-devel@gnu.org; Sat, 07 Feb 2009 19:55:25 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1LVxs2-0001p0-Lw
	for grub-devel@gnu.org; Sun, 08 Feb 2009 01:50:03 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1LVxwl-0004hD-HA
	for grub-devel@gnu.org; Sun, 08 Feb 2009 01:54:55 +0100
Date: Sun, 8 Feb 2009 01:54:55 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090208005455.GA17731@thorin>
References: <20090131125939.0a5c3bce@gibibit.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090131125939.0a5c3bce@gibibit.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] 5/5 Graphical menu (gfxmenu)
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
X-List-Received-Date: Sun, 08 Feb 2009 00:55:28 -0000

On Sat, Jan 31, 2009 at 12:59:39PM -0800, Colin D Bennett wrote:
> This long-awaited patch adds graphical menu support to GRUB 2.  It is
> largely the result of my work during the Google Summer of Code 2008.

:-)

> +# For gfxmenu.mod.
> +gfxmenu_mod_SOURCES = \

I think there's some patch/mod/hack for GRUB Legacy that is called like that.

Perhaps it'd be a good idea to use another name to avoid confusion.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


