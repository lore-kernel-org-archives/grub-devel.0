Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K7Xxc-0005PF-HM
	for mharc-grub-devel@gnu.org; Sat, 14 Jun 2008 11:46:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K7XxZ-0005O1-SP
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:46:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K7XxX-0005MX-TG
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:46:33 -0400
Received: from [199.232.76.173] (port=41544 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K7XxX-0005MQ-Od
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:46:31 -0400
Received: from mx20.gnu.org ([199.232.41.8]:39611)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K7XWc-0004iI-7G
	for grub-devel@gnu.org; Sat, 14 Jun 2008 11:18:42 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1K7U4f-0007Ao-05
	for grub-devel@gnu.org; Sat, 14 Jun 2008 07:37:37 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K7U2b-0000hv-AO
	for grub-devel@gnu.org; Sat, 14 Jun 2008 13:35:30 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K7U47-0001UE-Hk
	for grub-devel@gnu.org; Sat, 14 Jun 2008 13:37:03 +0200
Date: Sat, 14 Jun 2008 13:37:03 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080614113703.GA5636@thorin>
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Sat, 14 Jun 2008 15:46:34 -0000

On Fri, Jun 13, 2008 at 03:08:44PM +0800, Bean wrote:
> On Mon, Jun 2, 2008 at 11:41 PM, Bean <bean123ch@gmail.com> wrote:
> > Hi,
> >
> > This patch move the elf program header to the beginning, it should
> > solve the problem with coreboot.
> >
> > --
> > Bean
> >
> 
> Any comment ?

I don't have time to check atm, but please make sure it doesn't break
ieee1275 support.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


