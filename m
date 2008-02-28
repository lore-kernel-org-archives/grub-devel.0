Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUfvt-0004LZ-3Y
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUfvr-0004KK-D7
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUfvp-0004IV-9s
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUfvo-0004IP-WF
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:05 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JUfvo-00062z-Kj
	for grub-devel@gnu.org; Thu, 28 Feb 2008 05:24:04 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JUfvn-0007EO-JQ
	for grub-devel@gnu.org; Thu, 28 Feb 2008 11:24:03 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JUfu7-0000It-26
	for grub-devel@gnu.org; Thu, 28 Feb 2008 11:22:19 +0100
Date: Thu, 28 Feb 2008 11:22:19 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080228102219.GD350@thorin>
References: <511f47f50802250545v250797bdm8d2b6f8bc0d90ece@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <511f47f50802250545v250797bdm8d2b6f8bc0d90ece@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub2 doesn't parse .jpeg files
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
X-List-Received-Date: Thu, 28 Feb 2008 10:24:08 -0000

On Mon, Feb 25, 2008 at 07:15:03PM +0530, shirish wrote:
> Hi all,
>           I'm using grub 1.96+20080203-1ubuntu1 . Now in the directory
> /usr/share/images/desktop-base/ there are quite few images which are
> there. While some of the images work some didn't . Especially the
> .jpg/,jpeg files. (I don't remember which extension it was for I'm on
> a different machine atm. )
>           Another thing can one have any stuff from deviantart.com or
> openclipart.org which is .png & has the required resolution or not? I
> just have to add it to the path & that's it or something else also has
> to be done?

Before attributing the problem to the jpeg parser, I suggest you try converting
them to tga or png.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


