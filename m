Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1S8Cfc-0006Qc-P7
	for mharc-grub-devel@gnu.org; Thu, 15 Mar 2012 11:32:52 -0400
Received: from eggs.gnu.org ([208.118.235.92]:34220)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <remi.mathieu@neuf.fr>) id 1S7mUz-0007lz-01
	for grub-devel@gnu.org; Wed, 14 Mar 2012 07:36:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <remi.mathieu@neuf.fr>) id 1S7mUx-0004L2-7R
	for grub-devel@gnu.org; Wed, 14 Mar 2012 07:36:08 -0400
Received: from smtp21.services.sfr.fr ([93.17.128.2]:20867)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <remi.mathieu@neuf.fr>) id 1S7mUx-0004Kj-14
	for grub-devel@gnu.org; Wed, 14 Mar 2012 07:36:07 -0400
Received: from filter.sfr.fr (localhost [127.0.0.1])
	by msfrf2106.sfr.fr (SMTP Server) with ESMTP id 94C2570000BF
	for <grub-devel@gnu.org>; Wed, 14 Mar 2012 12:36:04 +0100 (CET)
Received: from [192.168.1.13] (96.174.62.62.rev.sfr.net [62.62.174.96])
	by msfrf2106.sfr.fr (SMTP Server) with ESMTP id 6FB217000086
	for <grub-devel@gnu.org>; Wed, 14 Mar 2012 12:36:04 +0100 (CET)
X-SFR-UUID: 20120314113604457.6FB217000086@msfrf2106.sfr.fr
Message-ID: <4F6082A4.7000304@neuf.fr>
Date: Wed, 14 Mar 2012 12:36:04 +0100
From: =?ISO-8859-1?Q?R=E9mi_Mathieu?= <remi.mathieu@neuf.fr>
User-Agent: Mozilla/5.0 (X11; Linux i686;
	rv:8.0) Gecko/20111124 Thunderbird/8.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Timeout and menu management
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 93.17.128.2
X-Mailman-Approved-At: Thu, 15 Mar 2012 11:32:51 -0400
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
X-List-Received-Date: Wed, 14 Mar 2012 11:36:13 -0000

Hi everybody

As a user, I don't really understand Grub's menu management, and 
particularly the hiding of the menu for "timeout" seconds before 
booting, to allow for the blind stricking of the key by the user in 
order to undertake special actions.

For a while, I have been using the option of chosing the previously 
chosen entry, with no timeout delay before booting. However, I found it 
difficult to get out of it, even with the existence of the grub-editenv 
command.  So I came back to a regular display of the menu, and the 
waiting of a few second to allow me for the choice of an alternate entry.

Tired of this Grub's behavior, I inserted a 06_custom file into 
/etc/grub.d to have the ability to skip the waiting, unless I press the 
Ctrl key as soon as my PC enters BIOS. In that case, Grub displays the 
menu and waits for "timeout" second before booting. It could wait for a 
infinite timeout, as I obviously attend the PC and do not need any 
default action to be taken (unless I die all of a suden, in which case, 
I dont give a damn of what the PC does).

So my point is the following :

with a "timeout=-1" statement, the menu is to be displayed, whatever 
other options are specified , no countdown is to be displayed
with a "timeout > 0" statement, the menu is to be displayed, and I do 
not see any reason for hiding it ; countdown may be displayed or hidden, 
according to the related option
with a "timeout=0", Grub as to boot immediately the default entry, 
unless a predefined "WaitKey" (one of the three status keys : Ctrl, Alt 
or Shift) in pressed down, in which case Grub behaves as with the 
"timeout=-1" situation

Arbiel

