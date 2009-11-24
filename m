Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCuGD-0004jI-Vi
	for mharc-grub-devel@gnu.org; Tue, 24 Nov 2009 07:12:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCuGC-0004j3-Fs
	for grub-devel@gnu.org; Tue, 24 Nov 2009 07:12:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCuG7-0004hl-OP
	for grub-devel@gnu.org; Tue, 24 Nov 2009 07:12:43 -0500
Received: from [199.232.76.173] (port=55822 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCuG7-0004hd-9Q
	for grub-devel@gnu.org; Tue, 24 Nov 2009 07:12:39 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:49966 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NCuG7-0005w2-1s
	for grub-devel@gnu.org; Tue, 24 Nov 2009 07:12:39 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCuG5-0003in-Hj
	for grub-devel@gnu.org; Tue, 24 Nov 2009 13:12:37 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NCuG5-00006Z-18
	for grub-devel@gnu.org; Tue, 24 Nov 2009 13:12:37 +0100
Date: Tue, 24 Nov 2009 13:12:37 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091124121237.GB32380@thorin>
References: <20091123235020.GA25886@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091123235020.GA25886@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: should i18n.h include misc.h if internal ?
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
X-List-Received-Date: Tue, 24 Nov 2009 12:12:44 -0000

On Mon, Nov 23, 2009 at 11:50:20PM +0000, Carles Pina i Estany wrote:
> 
> Other option would be to move these:
> ----
> const char *EXPORT_FUNC(grub_gettext_dummy) (const char *s);
> extern const char *(*EXPORT_VAR(grub_gettext)) (const char *s);
> ----
> 
> from misc.h to i18n.h (internal).

Yes, they belong there.  Make sure they're wrapped around #ifndef GRUB_UTIL.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


