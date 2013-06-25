Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Urapy-0003Qc-Ld
	for mharc-grub-devel@gnu.org; Tue, 25 Jun 2013 17:31:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33772)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1Urapv-0003QO-Gq
	for grub-devel@gnu.org; Tue, 25 Jun 2013 17:31:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1Urapt-0007XJ-QL
	for grub-devel@gnu.org; Tue, 25 Jun 2013 17:31:39 -0400
Received: from mx1.mokafive.com ([38.99.58.15]:29853)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1Urapt-0007XA-KW
	for grub-devel@gnu.org; Tue, 25 Jun 2013 17:31:37 -0400
Received: from localhost (10.83.71.41) by mail.moka5.com (10.83.66.81) with
	Microsoft SMTP Server id 8.3.264.0; Tue, 25 Jun 2013 14:31:36 -0700
Date: Tue, 25 Jun 2013 14:31:31 -0700
From: Geoffrey Thomas <gthomas@mokafive.com>
X-X-Sender: gthomas@salmon-of-wisdom.skyblue-technologies.com
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC] Moving from Bazaar (bzr) to git
In-Reply-To: <CAPbcu1NHJVv6q-uXm_=_=CjGnd43ebAQtDA-Fc7X6aYg7QT5Vg@mail.gmail.com>
Message-ID: <alpine.DEB.2.02.1306251431270.8008@salmon-of-wisdom.skyblue-technologies.com>
References: <1371924016.6521.24.camel@mattotaupa>
	<alpine.DEB.2.02.1306241839240.8008@salmon-of-wisdom.skyblue-technologies.com>
	<CAPbcu1NHJVv6q-uXm_=_=CjGnd43ebAQtDA-Fc7X6aYg7QT5Vg@mail.gmail.com>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"; format=flowed
X-detected-operating-system: by eggs.gnu.org: Windows 7 or 8
X-Received-From: 38.99.58.15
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
X-List-Received-Date: Tue, 25 Jun 2013 21:31:41 -0000

On Tue, 25 Jun 2013, Darik Horn wrote:

> On Mon, Jun 24, 2013 at 9:50 PM, Geoffrey Thomas <gthomas@mokafive.com> wrote:
>>
>> * A couple of commits (like
>> cjwatson@ubuntu.com-20110330103133-rwadssw622rhkogw / b38045f in my import)
>> seem to have an empty author name or email, when fast-exported, but a valid
>> committer. So I set the author to the committer.
>
> The latest git import helper correctly handles all of these bzr
> records.  If you put this file in /usr/local/bin, then you can move
> the entire GRUB history from bzr to git without any manual edits:
>
> https://github.com/felipec/git/blob/fc/master/contrib/remote-helpers/git-remote-bzr.py

Ah, thanks. I'm using bzr-fast-export, not git-remote-bzr, but that might 
be worth a shot. Theoretically they should export the same tree, I guess 
-- it looks like they're using the same solution.

Looks like git-remote-bzr doesn't handle the .bzrignore -> .gitignore 
munging that I included, so we would still need to fix those up, if we 
wanted ignores to work right when checking out an old commit (which I 
think is desirable).

-- 
Geoffrey Thomas
gthomas@mokafive.com

