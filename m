Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH3yL-0005q6-Nb
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 16:14:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH3yJ-0005oo-19
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:14:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH3yH-0005mc-8f
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:14:22 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH3yH-0005mV-6N
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:14:21 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JH3yH-0007Av-0A
	for grub-devel@gnu.org; Mon, 21 Jan 2008 16:14:21 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JH3yF-0001Cr-Op
	for grub-devel@gnu.org; Mon, 21 Jan 2008 22:14:20 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JH3wp-00046d-Ii
	for grub-devel@gnu.org; Mon, 21 Jan 2008 22:12:51 +0100
Date: Mon, 21 Jan 2008 22:12:51 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080121211251.GF15119@thorin>
References: <94a0ccbc0801211256u2b4a6950wd33cb0aef1120a3d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <94a0ccbc0801211256u2b4a6950wd33cb0aef1120a3d@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkimage: big core.img creating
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
X-List-Received-Date: Mon, 21 Jan 2008 21:14:23 -0000

On Mon, Jan 21, 2008 at 08:56:16PM +0000, Oleg Strikov wrote:
> Good day!
> I wanna create full core.img without any additional *.mod dependencies.
> I do it with:
> grub-mkimage -o image [BIG MODULES LIST]
> All is OK
> 
> But when i load grub2 i get something like
> "modules dir not initialized"

This means your prefix variable is not set.  How did you boot this image?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


