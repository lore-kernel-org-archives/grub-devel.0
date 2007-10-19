Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IiqSl-0003qY-Kx
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2007 07:56:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IiqSj-0003oK-NZ
	for grub-devel@gnu.org; Fri, 19 Oct 2007 07:56:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IiqSi-0003mD-Ad
	for grub-devel@gnu.org; Fri, 19 Oct 2007 07:56:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IiqSh-0003ln-SC
	for grub-devel@gnu.org; Fri, 19 Oct 2007 07:56:19 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IiqSh-0006tH-42
	for grub-devel@gnu.org; Fri, 19 Oct 2007 07:56:19 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IiqSe-0005YG-A3
	for grub-devel@gnu.org; Fri, 19 Oct 2007 13:56:16 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IiqSA-0001Nu-Cm
	for grub-devel@gnu.org; Fri, 19 Oct 2007 13:55:46 +0200
Date: Fri, 19 Oct 2007 13:55:46 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071019115546.GA5273@thorin>
References: <4717D0A2.7060903@casema.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4717D0A2.7060903@casema.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 i386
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
X-List-Received-Date: Fri, 19 Oct 2007 11:56:22 -0000

On Thu, Oct 18, 2007 at 11:31:14PM +0200, willem wrote:
> hello,
> i checked out grub2 from cvs and compiled it.
> I tried update-grub , but it failed because it cannot find the path to 
> device hda.
> In the latest kernels this name is changed to sda.
> 
> how can i change that in grub2 ?

Please try:

  sudo grub-probe -v /

and report.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


