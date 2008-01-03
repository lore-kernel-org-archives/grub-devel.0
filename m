Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JAQ3J-0002uF-UB
	for mharc-grub-devel@gnu.org; Thu, 03 Jan 2008 08:24:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JAQ3I-0002u2-7F
	for grub-devel@gnu.org; Thu, 03 Jan 2008 08:24:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JAQ3F-0002tq-4r
	for grub-devel@gnu.org; Thu, 03 Jan 2008 08:24:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JAQ3F-0002tn-0X
	for grub-devel@gnu.org; Thu, 03 Jan 2008 08:24:01 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JAQ3E-0000cd-Nl
	for grub-devel@gnu.org; Thu, 03 Jan 2008 08:24:00 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JAQ2k-0006tC-Ld
	for grub-devel@gnu.org; Thu, 03 Jan 2008 14:23:31 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JAQ01-00016Y-Rg
	for grub-devel@gnu.org; Thu, 03 Jan 2008 14:20:41 +0100
Date: Thu, 3 Jan 2008 14:20:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080103132041.GA4223@thorin>
References: <ca0f59980708030906i186b920ch260f55fb14a4c31a@mail.gmail.com>
	<ca0f59980711190223p49d1f00fn5437f05393e8f77f@mail.gmail.com>
	<ca0f59980712310859x4e852e5cvf30ec1b3daac3293@mail.gmail.com>
	<200801030019.24885.okuji@enbug.org>
	<ca0f59980801030049w7afb992dk2c06ac8499cb8702@mail.gmail.com>
	<20080103113532.GA6358@thorin>
	<ca0f59980801030453k3a4f83e4na7141aa5f51a17a9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980801030453k3a4f83e4na7141aa5f51a17a9@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Transparent decompression with file system filter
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
X-List-Received-Date: Thu, 03 Jan 2008 13:24:04 -0000

On Thu, Jan 03, 2008 at 08:53:19PM +0800, Bean wrote:
> On Jan 3, 2008 7:35 PM, Robert Millan <rmh@aybabtu.com> wrote:
> > How does grub_zfile_open differ from grub_gzfile_open ?
> 
> grub_gzfile_open only handle gzip file, while grub_zfile_open handle
> compressed file in general. when module like gzio starts, it register
> a structure that grub_zfile_open would use to call the decompression
> routine. the binding is dynamic, the modules that use grub_zfile_open
> doesn't depend on the specific decompression module.

Ah, sounds nice.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


