Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0Wzm-0007zE-Hj
	for mharc-grub-devel@gnu.org; Sun, 03 May 2009 04:24:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0Wzk-0007vG-0A
	for grub-devel@gnu.org; Sun, 03 May 2009 04:24:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0Wzf-0007o7-Bk
	for grub-devel@gnu.org; Sun, 03 May 2009 04:24:19 -0400
Received: from [199.232.76.173] (port=45297 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0Wzf-0007nv-3g
	for grub-devel@gnu.org; Sun, 03 May 2009 04:24:15 -0400
Received: from moutng.kundenserver.de ([212.227.126.187]:53918)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1M0Wze-0001sc-Kn
	for grub-devel@gnu.org; Sun, 03 May 2009 04:24:15 -0400
Received: from [85.180.29.153] (e180029153.adsl.alicedsl.de [85.180.29.153])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0MKv5w-1M0Wzc08ZE-0001Fo; Sun, 03 May 2009 10:24:12 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <7abf96460905021929l28a15f55g769a99abb0f644e6@mail.gmail.com>
References: <7abf96460905021929l28a15f55g769a99abb0f644e6@mail.gmail.com>
Content-Type: text/plain
Date: Sun, 03 May 2009 10:24:11 +0200
Message-Id: <1241339051.3750.5.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1+X8Jzzb5aYpKp3DU9OM3mhKvtqumk7BrSArMX
	D0Xo7OBGvbaBGfH7gFnoDN8oK8+plrw5AdZIQWbPgaIeCDjeIH
	6qccozaVWVfVin7D12H/A==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: REQUEST: Tutorial on how to add a patch to GRUB2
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
X-List-Received-Date: Sun, 03 May 2009 08:24:20 -0000

Am Sonntag, den 03.05.2009, 12:29 +1000 schrieb Chip Panarchy:
> Hello
> 
> Can someone please provide me with a tutorial on how to add a patch to GRUB2?
> 
> Thanks in advance,
> 
> Panarchy
> 
> PS: The patch I want to add is the 64-bit FreeBSD one.
> 

Why do you need a tutorial for this?
Just checkout the source code and then apply the patch with `cd grub2;patch -p1 < patchfile'.

-- 
Felix Zielcke



