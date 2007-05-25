Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HrbRP-0003j5-D2
	for mharc-grub-devel@gnu.org; Fri, 25 May 2007 11:10:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HrbRN-0003h9-MK
	for grub-devel@gnu.org; Fri, 25 May 2007 11:10:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HrbRM-0003gY-3z
	for grub-devel@gnu.org; Fri, 25 May 2007 11:10:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HrbRL-0003gV-VG
	for grub-devel@gnu.org; Fri, 25 May 2007 11:10:51 -0400
Received: from wolff.to ([66.93.197.194])
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <bruno@wolff.to>) id 1HrbRL-0003ZF-LZ
	for grub-devel@gnu.org; Fri, 25 May 2007 11:10:51 -0400
Received: (qmail 14257 invoked by uid 500); 25 May 2007 15:11:03 -0000
Date: Fri, 25 May 2007 10:11:03 -0500
From: Bruno Wolff III <bruno@wolff.to>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070525151103.GA12477@wolff.to>
References: <10779735.post@talk.nabble.com> <20070524160348.GA13048@aragorn>
	<f368tj$avp$1@sea.gmane.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f368tj$avp$1@sea.gmane.org>
User-Agent: Mutt/1.4.2.1i
X-detected-kernel: Linux 2.6, seldom 2.4 (older, 4)
Subject: Re: TPM chip and Grub bootloader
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
X-List-Received-Date: Fri, 25 May 2007 15:10:53 -0000

On Fri, May 25, 2007 at 11:06:49 +0200,
  Patrick Georgi <patrick@georgi-clan.de> wrote:
> 
> As so often, it can be used for, and against the user. Binding certain 
> data to a machine (eg. certificates) and making it non-trivial to get at 
> them.

And the way to tell is who has the keys that are stored on the TPM chip.
If it is use, then things are good. If it is someone else, then things
are bad.


