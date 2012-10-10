Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TM1i2-0004MR-H7
	for mharc-grub-devel@gnu.org; Wed, 10 Oct 2012 15:12:46 -0400
Received: from eggs.gnu.org ([208.118.235.92]:33572)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TM1hz-0004Kd-TG
	for grub-devel@gnu.org; Wed, 10 Oct 2012 15:12:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TM1hy-0002dL-O5
	for grub-devel@gnu.org; Wed, 10 Oct 2012 15:12:43 -0400
Received: from qmta08.emeryville.ca.mail.comcast.net ([76.96.30.80]:54248)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TM1hy-0002d8-HE
	for grub-devel@gnu.org; Wed, 10 Oct 2012 15:12:42 -0400
Received: from omta02.emeryville.ca.mail.comcast.net ([76.96.30.19])
	by qmta08.emeryville.ca.mail.comcast.net with comcast
	id 9XAa1k0010QkzPwA8XChne; Wed, 10 Oct 2012 19:12:41 +0000
Received: from [192.168.1.145] ([24.9.205.42])
	by omta02.emeryville.ca.mail.comcast.net with comcast
	id 9X7f1k00l0vQSkg8NX7geS; Wed, 10 Oct 2012 19:07:41 +0000
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Apple Message framework v1283)
Subject: Re: Signature verification in GRUB
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <20121010183311.GA15393@srcf.ucam.org>
Date: Wed, 10 Oct 2012 13:07:39 -0600
Content-Transfer-Encoding: 7bit
Message-Id: <8934E0A8-53D2-4B02-B7C6-14807B287214@colorremedies.com>
References: <alpine.DEB.2.02.1210091456130.27430@salmon-of-wisdom>
	<0A339188-C432-43E9-AE19-23713E88A26E@colorremedies.com>
	<20121010183311.GA15393@srcf.ucam.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1283)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 76.96.30.80
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 Oct 2012 19:12:44 -0000


On Oct 10, 2012, at 12:33 PM, Matthew Garrett wrote:

> On Tue, Oct 09, 2012 at 06:32:49PM -0600, Chris Murphy wrote:
> 
>> Basically Fedora 18 will be the first Fedora to support UEFI Secure 
>> Boot. They are moving to a shim bootloader before GRUB2 because GRUB2 
>> is GPLv3 licensed, which requires making signing keys available 
>> (Installation Method requirement) so users can still make their own 
>> modifications and boot the system with those modifications.
> 
> This isn't quite accurate - GPLv3 wasn't an issue, but using shim makes 
> it easier to guarantee that users can exercise their freedoms and also 
> means we don't have to upload a binary to Microsoft every time we update 
> grub.

Thanks for the clarification. That makes more sense.

Chris Murphy

