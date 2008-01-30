Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKDIl-00087d-Tp
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 08:48:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKDIk-000870-Mk
	for grub-devel@gnu.org; Wed, 30 Jan 2008 08:48:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKDIi-00086D-PV
	for grub-devel@gnu.org; Wed, 30 Jan 2008 08:48:29 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKDIi-000868-Ld
	for grub-devel@gnu.org; Wed, 30 Jan 2008 08:48:28 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKDIi-0001vP-7N
	for grub-devel@gnu.org; Wed, 30 Jan 2008 08:48:28 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKDIf-00048G-BE
	for grub-devel@gnu.org; Wed, 30 Jan 2008 14:48:27 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKDGp-0004Dk-3C
	for grub-devel@gnu.org; Wed, 30 Jan 2008 14:46:31 +0100
Date: Wed, 30 Jan 2008 14:46:31 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080130134631.GB15861@thorin>
References: <63863.201.21.145.69.1201632364.squirrel@webmail.sistemafenix.com.br>
	<20080129202910.GA17207@thorin>
	<61569.201.21.145.69.1201653198.squirrel@webmail.sistemafenix.com.br>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <61569.201.21.145.69.1201653198.squirrel@webmail.sistemafenix.com.br>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub Change HELP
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
X-List-Received-Date: Wed, 30 Jan 2008 13:48:31 -0000

On Tue, Jan 29, 2008 at 10:33:18PM -0200, gilberto@sistemafenix.com.br wrote:
> Robert thank you, You are great person, because worry with problems of the
> others people. The best demonstration of the spirit GNU is this.
> 
> I will try put this code, in source grub,
> 
> > if (*((grub_uint8_t *) 0x000ffa17))
> >   grub_env_set ("default", "1");
> > else
> >   grub_env_set ("default", "0");
> 
> but the problem is where??? I thought put in stage2.c. What do you think?

That was for GRUB 2, which is the only version in development right now.  For
GRUB Legacy it'd be a bit more complicated I think.

In init.c / grub_machine_init; you want to do that after heap has been
initialized, so that grub_env_set() will have an effect.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


