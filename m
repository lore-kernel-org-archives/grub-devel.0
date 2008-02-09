Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNnTo-0005kw-Vz
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 06:02:45 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNnTn-0005k5-Mn
	for grub-devel@gnu.org; Sat, 09 Feb 2008 06:02:43 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNnTl-0005iJ-Vb
	for grub-devel@gnu.org; Sat, 09 Feb 2008 06:02:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNnTl-0005i5-RO
	for grub-devel@gnu.org; Sat, 09 Feb 2008 06:02:41 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNnTl-000155-KX
	for grub-devel@gnu.org; Sat, 09 Feb 2008 06:02:41 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JNnTk-0000Rh-5A
	for grub-devel@gnu.org; Sat, 09 Feb 2008 12:02:40 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JNnSD-0008Gg-JD
	for grub-devel@gnu.org; Sat, 09 Feb 2008 12:01:05 +0100
Date: Sat, 9 Feb 2008 12:01:05 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080209110105.GG21087@thorin>
References: <47ACDDF4.5040307@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47ACDDF4.5040307@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] print CR as hex in cat command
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
X-List-Received-Date: Sat, 09 Feb 2008 11:02:44 -0000

On Fri, Feb 08, 2008 at 11:55:48PM +0100, Christian Franke wrote:
> Here a small patch for a minor issue:
> cat command does not work well for files including '\r' because the 
> previous line may be overwritten.
> In grub-emu, files with cr/lf line endings are invisible due to ncurses 
> behavior.
> 
> Christian
> 
> 2008-02-08  Christian Franke  <franke@computer.org>
> 
> 	* commands/cat.c (grub_cmd_cat): Print '\r' as hex to
> 	avoid overwriting previous output.
> 	* kern/rescue.c (grub_rescue_cmd_cat): Likewise.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


