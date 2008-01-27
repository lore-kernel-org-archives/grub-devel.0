Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJ31f-00033S-Rr
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 03:38:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJ31e-00032l-8v
	for grub-devel@gnu.org; Sun, 27 Jan 2008 03:38:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJ31c-00032D-UU
	for grub-devel@gnu.org; Sun, 27 Jan 2008 03:38:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJ31c-00031w-Qm
	for grub-devel@gnu.org; Sun, 27 Jan 2008 03:38:00 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1JJ31Y-00088R-TP; Sun, 27 Jan 2008 03:37:57 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JJ31Q-00051b-22; Sun, 27 Jan 2008 09:37:49 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JJ2zl-0002he-Fy; Sun, 27 Jan 2008 09:36:05 +0100
Date: Sun, 27 Jan 2008 09:36:05 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Pavel Roskin <proski@gnu.org>
Message-ID: <20080127083605.GB10238@thorin>
References: <20080126194444.16214.26226.stgit@dv.roinet.com>
	<20080126195937.GC6486@thorin>
	<20080126151102.lo2xgh1bi88ksw4k@webmail.spamcop.net>
	<20080126202457.GA7323@thorin>
	<20080126153134.cvlkgjudc04w08co@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080126153134.cvlkgjudc04w08co@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] Don't abort if prefix is not set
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
X-List-Received-Date: Sun, 27 Jan 2008 08:38:02 -0000

On Sat, Jan 26, 2008 at 03:31:34PM -0500, Pavel Roskin wrote:
> >>I found that prefix would not be set on PowerPC if /memory/available
> >>is missing.
> >
> >Sounds strange.. how is that so?
> 
> Because the environment is allocated in the heap, I believe.

It is, but I'd have expected GRUB to issue grub_fatal() when this happens. :-/

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


