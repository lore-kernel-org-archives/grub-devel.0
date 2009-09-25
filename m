Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mr4LJ-0005WS-N8
	for mharc-grub-devel@gnu.org; Fri, 25 Sep 2009 02:31:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mr4LH-0005WG-63
	for grub-devel@gnu.org; Fri, 25 Sep 2009 02:31:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mr4LB-0005VK-Uy
	for grub-devel@gnu.org; Fri, 25 Sep 2009 02:31:42 -0400
Received: from [199.232.76.173] (port=40893 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mr4LB-0005VF-Ql
	for grub-devel@gnu.org; Fri, 25 Sep 2009 02:31:37 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:61976)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mr4LB-0005CV-EH
	for grub-devel@gnu.org; Fri, 25 Sep 2009 02:31:37 -0400
Received: by fxm1 with SMTP id 1so1939681fxm.31
	for <grub-devel@gnu.org>; Thu, 24 Sep 2009 23:31:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=BEN75+CvKVNH7yTSVE2cEwWxfTSV02Yi8ytAvKkOh4Y=;
	b=odqHx+tZG1iEMyf3npwnSr191vns+SRHgODOL8nLZExMV5VRc8c6rmLa3Ev3LJSrRD
	LB3bipo+GLQP2U6BiNvnu3gLLdRS5KXwWObwewrJtfGwnE9+fkGvlVBKVbkXtxO6o3op
	JIwqgM5oc/WBYVLiawg00k/BSth8hn1Wb1AGY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	b=JsB9hBylsYtMULM9isUVCWgvxVWK8W06NZVGAb29Ml7fAi2HV0kHU4yUHYt7CXTlMB
	xeq6AF30jwalY8qyc3a+CVE1d1rJhrT+yXc98/KX3dgfE9Nf8mFGzua6UTyvwjnJO698
	AZkr35yhsjU/nf5vluWO6uG/emmb8GOkOlRUc=
Received: by 10.86.170.22 with SMTP id s22mr696048fge.37.1253860295883;
	Thu, 24 Sep 2009 23:31:35 -0700 (PDT)
Received: from ?82.130.80.106? (hg-public-dock-106-dhcp.ethz.ch
	[82.130.80.106])
	by mx.google.com with ESMTPS id 12sm947024fgg.0.2009.09.24.23.31.34
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 24 Sep 2009 23:31:35 -0700 (PDT)
Message-ID: <4ABC63C6.4060903@gmail.com>
Date: Fri, 25 Sep 2009 08:31:34 +0200
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: Dean Loros <ubuntu1user@gmail.com>
References: <4ABC4AD5.8070302@gmail.com>
In-Reply-To: <4ABC4AD5.8070302@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: grub-devel@gnu.org, Colin Watson <cjwatson@ubuntu.com>
Subject: Re: Current Grub2 & problem with /boot on different drive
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
X-List-Received-Date: Fri, 25 Sep 2009 06:31:44 -0000

Dean Loros wrote:
> Greetings Colin & Vladimir--
> Tried the patched grub2--I've gone back to the 3 1/2 minutes to menu
> with it--before it was 3 min 50 sec--so it is a slight
> improvement--any other ideas?
>
Can you issue "set" from grub console. Are you sure you really use my
version?
> Cheers!!!
> Dean
>> I am "pub-crawling" tonight--I will do that tonight after (if I am
>> able ;)  )--if not, I will do it tomorrow evening (after 6pm
>> Pacific)----Here's to it working much better--have a pint tonight for
>> it working well.
>>
>> Cheers!!!
>>
>> Dean
>>
>> On Wed, Sep 23, 2009 at 10:51 AM, Colin Watson <cjwatson@ubuntu.com
>> <mailto:cjwatson@ubuntu.com>> wrote:
>> On Tue, Sep 22, 2009 at 07:11:44AM -0700, Dean Loros wrote:
>> > What do you think of Vladimir's WIP patch?  I'm "game" to give it a
>> > whirl...I have not had time to really look thru all the changes, but
>> > almost anything would be better than the current time to menu.
>>
>> Could you try upgrading grub-common and grub-pc from my PPA? They aren't
>> there yet, but should be fairly soon.
>>
>>  https://launchpad.net/~cjwatson/+archive/ppa
>> <https://launchpad.net/%7Ecjwatson/+archive/ppa>
>>
>> Make sure that you run 'sudo grub-install <your boot device>' after
>> installation and before rebooting. (The package may manage to do this
>> automatically, but it's best to make sure.)
>>
>> Thanks,
>>
>> --
>> Colin Watson                                      
>> [cjwatson@ubuntu.com <mailto:cjwatson@ubuntu.com>]
>
> -- 
> Dean Loros
> autocrosser at ubuntuforums.org
> Performance by Design Ltd.



