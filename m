Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KNDkr-0000jR-4b
	for mharc-grub-devel@gnu.org; Sun, 27 Jul 2008 17:26:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KNDkp-0000hf-4N
	for grub-devel@gnu.org; Sun, 27 Jul 2008 17:26:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KNDkn-0000f9-BV
	for grub-devel@gnu.org; Sun, 27 Jul 2008 17:26:10 -0400
Received: from [199.232.76.173] (port=48966 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KNDkn-0000ez-7s
	for grub-devel@gnu.org; Sun, 27 Jul 2008 17:26:09 -0400
Received: from aybabtu.com ([69.60.117.155]:51688)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KNDkm-00044m-S8
	for grub-devel@gnu.org; Sun, 27 Jul 2008 17:26:09 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KNDeL-00030v-Ji
	for grub-devel@gnu.org; Sun, 27 Jul 2008 23:19:30 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KNDjp-0006NB-D9
	for grub-devel@gnu.org; Sun, 27 Jul 2008 23:25:09 +0200
Date: Sun, 27 Jul 2008 23:25:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080727212509.GA24358@thorin>
References: <ca0f59980807271052o18cfc7f4x57b12a4bd32a087e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980807271052o18cfc7f4x57b12a4bd32a087e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] buffered file read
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
X-List-Received-Date: Sun, 27 Jul 2008 21:26:11 -0000

On Mon, Jul 28, 2008 at 01:52:40AM +0800, Bean wrote:
> 
> 	* video/png.c (grub_video_reader_png): Use grub_buffile_open to open
> 	file.
> 
> 	* video/jpeg.c (grub_video_reader_jpeg): Likewise.
> 
> 	* video/tga.c (grub_video_reader_tga): Likewise.

Maybe it's a good idea to use it in the font loader too?  In font/manager.c's
add_font().

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


