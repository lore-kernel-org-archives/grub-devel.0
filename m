Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IqACD-0003fe-Rh
	for mharc-grub-devel@gnu.org; Thu, 08 Nov 2007 11:25:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IqACC-0003eW-If
	for grub-devel@gnu.org; Thu, 08 Nov 2007 11:25:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IqAC9-0003bX-Uj
	for grub-devel@gnu.org; Thu, 08 Nov 2007 11:25:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IqAC9-0003bA-Nj
	for grub-devel@gnu.org; Thu, 08 Nov 2007 11:25:29 -0500
Received: from pne-smtpout4-sn2.hy.skanova.net ([81.228.8.154])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1IqAC9-00036B-3l
	for grub-devel@gnu.org; Thu, 08 Nov 2007 11:25:29 -0500
Received: from [127.0.0.1] (88.193.32.97) by pne-smtpout4-sn2.hy.skanova.net
	(7.3.129) id 471A7B0C0010AE71 for grub-devel@gnu.org;
	Thu, 8 Nov 2007 17:25:07 +0100
Message-ID: <473337FC.9000405@nic.fi>
Date: Thu, 08 Nov 2007 18:23:24 +0200
From: =?ISO-8859-15?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.6 (Windows/20070728)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <fgihln$flh$1@ger.gmane.org>	<472F3D31.3010204@nic.fi>	<fgo3rt$83k$1@ger.gmane.org>	<4730DE0F.9090103@nic.fi>	<fgrqo0$p1s$1@ger.gmane.org>	<4731DD6C.6080807@nic.fi>	<fgt213$ts$1@ger.gmane.org>	<4732113E.5070305@nic.fi>
	<fgu8v2$9m9$1@ger.gmane.org>
In-Reply-To: <fgu8v2$9m9$1@ger.gmane.org>
X-Enigmail-Version: 0.95.5
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: Outline menu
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
X-List-Received-Date: Thu, 08 Nov 2007 16:25:32 -0000

Markus Elfring wrote:
>> Menu commands can have children already so you would get hierarchy
>> information from there. Shortcut key you could just add as extra
>> argument for menu, like --hotkey="1"
> 
> Will an explanation of the data format be added to the wiki?

I assume someone will at some point write documentation about grub
scripting language. You are free to start the documentation project.
Just to point it out, grub scripting language works like entering
commands in the prompt. Its just a sequence of multiple commands.

Those below are an example what menu definition would look in grub
scripting language:

>> In example:
>> menu "foo" {
>>   menu "bar" {
>>     menu "zot" {
>>     }
>>   }
>> }
> 
> Can an item be reused at different levels in the hierarchy without repetition of
> its definition (attribute set)?

Depending what you mean by attribute set. In case you mean visual look,
then that was the plan you could eg. define menuitem and if you do not
have more stricter definitions then that would be used for every
menuitem. In case you mean cloning menu hierarchy under other name, then
that is not planned (and I do not even see a need for it).

>> Though I am not sure how well this outline view is supported by the
>> current parser. Marco, perhaps you could share some insights?
> 
> How is the state of the GRUB 2 menu browser at the moment?

There is old text menu, and that will be replaced with the new design
when its development starts.

>> I had a look at example mp3 playlist in opml format and it seems to be
>> data description language (like what xml is). What we have in grub
>> script is a scripting language that has commands to construct data (menu).
> 
> Is a manual available already?

See above about grub scripting language.



