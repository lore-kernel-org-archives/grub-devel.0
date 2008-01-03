Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAW7o-0007JX-MD
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2008 14:53:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAW7m-0007FA-K5
	for grub-devel@gnu.org; Thu, 03 Jan 2008 14:53:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAW7i-00076S-Pm
	for grub-devel@gnu.org; Thu, 03 Jan 2008 14:53:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAW7i-000769-LY
	for grub-devel@gnu.org; Thu, 03 Jan 2008 14:53:02 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JAW7i-0001uZ-8J
	for grub-devel@gnu.org; Thu, 03 Jan 2008 14:53:02 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JAW5L-0007TJ-O4
	for grub-devel@gnu.org; Thu, 03 Jan 2008 20:50:36 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JAW2W-0008VK-C1
	for grub-devel@gnu.org; Thu, 03 Jan 2008 20:47:40 +0100
Date: Thu, 3 Jan 2008 20:47:40 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080103194740.GA32489@thorin>
References: <94a0ccbc0801030855i3e66ecb3w55484543429b72e2@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <94a0ccbc0801030855i3e66ecb3w55484543429b72e2@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Using UTF-8 in grub2 env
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
X-List-Received-Date: Thu, 03 Jan 2008 19:53:06 -0000

On Thu, Jan 03, 2008 at 04:55:16PM +0000, Oleg Strikov wrote:
> Good day!
> Is there any way to grub_printf() UTF-8 string?
> I wanna make some i18n output using cyrillic symbols (with L"strings"), but
> i get only "?????" :(

Did you setup gfxterm as per instructions in http://grub.enbug.org/gfxterm ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


