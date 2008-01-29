Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJqjn-0007Hc-Tk
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 08:42:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJqjm-0007Gm-2H
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:42:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJqjk-0007G2-IK
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:42:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJqjk-0007Fx-Di
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:42:52 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJqjk-0006OB-9h
	for grub-devel@gnu.org; Tue, 29 Jan 2008 08:42:52 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJqjj-0001T8-0i
	for grub-devel@gnu.org; Tue, 29 Jan 2008 14:42:51 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJqiG-0000S0-4m
	for grub-devel@gnu.org; Tue, 29 Jan 2008 14:41:20 +0100
Date: Tue, 29 Jan 2008 14:41:20 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080129134120.GC27435@thorin>
References: <5cc84b460801281910v5fb8ac79pda9491c57b5cc585@mail.gmail.com>
	<87fxwhc9uv.fsf@xs4all.nl> <20080129085932.GB30048@thorin>
	<87fxwhatda.fsf@xs4all.nl> <20080129091932.GH30048@thorin>
	<ca0f59980801290132s7514c9fexdb8fa812cc95124f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801290132s7514c9fexdb8fa812cc95124f@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: eltorito support ..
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
X-List-Received-Date: Tue, 29 Jan 2008 13:42:54 -0000

On Tue, Jan 29, 2008 at 05:32:15PM +0800, Bean wrote:
> >
> > Besides, unlike floppy or disk boot, code size is not that much of an issue
> > for cdrom boot.
> 
> i think biosdisk support for cd access shouldn't be too difficult,
> there is similar code in grub legacy.

There's code to do this in GRUB 2 at:

  http://code.google.com/p/google-summer-of-code-2007-gnu/downloads/list

but it isn't in a working state :-/

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


