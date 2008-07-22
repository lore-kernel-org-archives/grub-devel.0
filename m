Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KLQ7H-0007uU-OD
	for mharc-grub-devel@gnu.org; Tue, 22 Jul 2008 18:13:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KLQ7F-0007ti-US
	for grub-devel@gnu.org; Tue, 22 Jul 2008 18:13:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KLQ7E-0007si-8X
	for grub-devel@gnu.org; Tue, 22 Jul 2008 18:13:53 -0400
Received: from [199.232.76.173] (port=42077 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KLQ7E-0007sS-2M
	for grub-devel@gnu.org; Tue, 22 Jul 2008 18:13:52 -0400
Received: from aybabtu.com ([69.60.117.155]:60908)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KLQ7C-0004Bg-E5
	for grub-devel@gnu.org; Tue, 22 Jul 2008 18:13:51 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KLQ1A-0003CG-W4; Wed, 23 Jul 2008 00:07:38 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KLQ67-0004JY-2g; Wed, 23 Jul 2008 00:12:43 +0200
Date: Wed, 23 Jul 2008 00:12:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080722221243.GD15825@thorin>
References: <20080721014952.257d99d4.dn.tlp@gmx.net>
	<20080721064824.5c5f840e@gibibit.com>
	<20080721223837.46c3e052.dn.tlp@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080721223837.46c3e052.dn.tlp@gmx.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Colin D Bennett <colin@gibibit.com>
Subject: Re: Strong Crypto Support for GRUB2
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
X-List-Received-Date: Tue, 22 Jul 2008 22:13:54 -0000

On Mon, Jul 21, 2008 at 10:38:37PM +0200, Simon Peter wrote:
> > > What's missing to get my code into GRUB2 mainline?
> > I think you'll have to assign copyright to the FSF.
> 
> What part of it?
> 
> I learned that Michael Gorven already replaced the problematic parts
> (RIPEMD and AES) with versions from libgcrypt.

That sounds very good.  I think it was the stumbling block last time.

I expect Marco or Okuji will contact you soon about copyright assignment.
If they haven't already, you might want to mail them a reminder.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


