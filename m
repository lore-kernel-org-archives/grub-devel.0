Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J7R3Q-0006Wj-3w
	for mharc-grub-devel@gnu.org; Wed, 26 Dec 2007 02:51:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J7R3P-0006We-Df
	for grub-devel@gnu.org; Wed, 26 Dec 2007 02:51:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J7R3M-0006WK-Ta
	for grub-devel@gnu.org; Wed, 26 Dec 2007 02:51:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J7R3M-0006WH-Nu
	for grub-devel@gnu.org; Wed, 26 Dec 2007 02:51:48 -0500
Received: from mx20.gnu.org ([199.232.41.8])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J7R3M-0000QB-A1
	for grub-devel@gnu.org; Wed, 26 Dec 2007 02:51:48 -0500
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1J7R3L-0002Lr-LT
	for grub-devel@gnu.org; Wed, 26 Dec 2007 02:51:47 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J7R3D-0000Cg-Oh
	for grub-devel@gnu.org; Wed, 26 Dec 2007 08:51:41 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J7R2q-0002cb-Vf
	for grub-devel@gnu.org; Wed, 26 Dec 2007 08:51:16 +0100
Date: Wed, 26 Dec 2007 08:51:16 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071226075116.GA9681@thorin>
References: <ca0f59980712231152n2b4ff96bjf13c8a05de04f527@mail.gmail.com>
	<ca0f59980712231204y61340ba6jb2c82e8fe051dfe8@mail.gmail.com>
	<20071223214851.GB28105@thorin>
	<ca0f59980712232040o6e612ecdr8cf1cb4b1a8fa87e@mail.gmail.com>
	<20071224125952.GA23228@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20071224125952.GA23228@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: [PATCH] cpio and tar filesystem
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
X-List-Received-Date: Wed, 26 Dec 2007 07:51:51 -0000

On Mon, Dec 24, 2007 at 01:59:53PM +0100, Robert Millan wrote:
> > 
> > 2007-12-24  Bean  <bean123ch@gmail.com>
> > 
> > 	* conf/common.rmk (pkgdata_MODULES): Add cpio.mod.
> > 	(cpio_mod_SOURCES): New variable.
> > 	(cpio_mod_CFLAGS): Likewise.
> > 	(cpio_mod_LDFLAGS): Likewise.
> > 
> > 	* fs/cpio.c: New file.
> > 
> > 	* conf/i386-pc.rmk (grub_emu_SOURCES): Add cpio.c.
> > 
> > 	* conf/i386-efi.rmk (grub_emu_SOURCES): Likewise.
> > 
> > 	* conf/i386-linuxbios.rmk (grub_emu_SOURCES): Likewise.
> > 
> > 	* conf/powerpc-ieee1275.rmk (grub_emu_SOURCES): Likewise.
> 
> Looks good to me.  If nobody has any objection, I'll check this in.

Done.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


