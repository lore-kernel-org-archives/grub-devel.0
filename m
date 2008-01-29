Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJx6n-0008GJ-4o
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 15:31:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJx6l-0008Fm-Rd
	for grub-devel@gnu.org; Tue, 29 Jan 2008 15:31:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJx6l-0008FS-5f
	for grub-devel@gnu.org; Tue, 29 Jan 2008 15:31:03 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJx6k-0008FN-U8
	for grub-devel@gnu.org; Tue, 29 Jan 2008 15:31:02 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJx6k-0004Pt-Qs
	for grub-devel@gnu.org; Tue, 29 Jan 2008 15:31:02 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJx6j-0002fQ-0H
	for grub-devel@gnu.org; Tue, 29 Jan 2008 21:31:01 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJx4w-0004V2-Ui
	for grub-devel@gnu.org; Tue, 29 Jan 2008 21:29:10 +0100
Date: Tue, 29 Jan 2008 21:29:10 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129202910.GA17207@thorin>
References: <63863.201.21.145.69.1201632364.squirrel@webmail.sistemafenix.com.br>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <63863.201.21.145.69.1201632364.squirrel@webmail.sistemafenix.com.br>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Grub Change HELP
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
X-List-Received-Date: Tue, 29 Jan 2008 20:31:04 -0000

On Tue, Jan 29, 2008 at 04:46:04PM -0200, gilberto@sistemafenix.com.br wrote:
> 
> Hi, People, my name is Gilberto I from Brazil, I am development of Linux
> FeniX - www.sistemafenix.com.br
> I need your help about grub.
> I have a problem with grub source and I need your help urgently, I need
> change the code of the grub I need modify the boot loader code(grub) to
> check the  byte at memory location 0x000ffa17. If
> this byte is 0x00, then go to the normal Windows booting, if this byte is
> 0x01, then
> go to the Instant On booting.
> 
> But I need help to make this. Please help me. If necessary I will pay.

Try inserting something like this in the right place (e.g. grub_machine_init):

if (*((grub_uint8_t *) 0x000ffa17))
  grub_env_set ("default", "1");
else
  grub_env_set ("default", "0");

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


