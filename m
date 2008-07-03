Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KEXfs-0002Jp-GN
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 18:53:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KEXfq-0002IL-Ec
	for grub-devel@gnu.org; Thu, 03 Jul 2008 18:53:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KEXfo-0002H0-W7
	for grub-devel@gnu.org; Thu, 03 Jul 2008 18:53:10 -0400
Received: from [199.232.76.173] (port=42382 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KEXfo-0002Gm-Tw
	for grub-devel@gnu.org; Thu, 03 Jul 2008 18:53:08 -0400
Received: from aybabtu.com ([69.60.117.155]:50422)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KEXfn-00015N-5T
	for grub-devel@gnu.org; Thu, 03 Jul 2008 18:53:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KEXbp-0007U7-Gp
	for grub-devel@gnu.org; Fri, 04 Jul 2008 00:49:01 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KEXfA-00074Z-UG
	for grub-devel@gnu.org; Fri, 04 Jul 2008 00:52:28 +0200
Date: Fri, 4 Jul 2008 00:52:28 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080703225228.GB4074@thorin>
References: <20080614193028.GB840@thorin>
	<ca0f59980806141244t6ed39f11x7768c1cbd8105472@mail.gmail.com>
	<20080615132552.GA17222@thorin>
	<ca0f59980806150709w386f9fc7q132aecda13c87bc3@mail.gmail.com>
	<ca0f59980806300606p11dfcf0frd64b46cb1a3a2df5@mail.gmail.com>
	<20080701155427.GA6985@thorin>
	<ca0f59980807020039h1fcd3ae6p9e37ca77bdd0880f@mail.gmail.com>
	<877ic27skd.fsf@xs4all.nl> <1215108580.4585.11.camel@dv>
	<ca0f59980807031311h5b801873qc7c79a4e9daa6aa5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980807031311h5b801873qc7c79a4e9daa6aa5@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Save/Load environment variable support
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
X-List-Received-Date: Thu, 03 Jul 2008 22:53:10 -0000

On Fri, Jul 04, 2008 at 04:11:07AM +0800, Bean wrote:
> 
> BTW, I think update-grub should create a new grubenv if it doesn't
> exists, so that user won't see the file not found error.

Would be interesting if update-grub added a "savedefault" blob to each
menuentry, and loaded the default afterwards (unless instructed otherwise
by the user).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


