Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QQhSL-0005SG-1Z
	for mharc-grub-devel@gnu.org; Sun, 29 May 2011 10:59:05 -0400
Received: from eggs.gnu.org ([140.186.70.92]:35298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQhSI-0005QE-DC
	for grub-devel@gnu.org; Sun, 29 May 2011 10:59:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQhSH-0002fe-Dd
	for grub-devel@gnu.org; Sun, 29 May 2011 10:59:02 -0400
Received: from mail-yw0-f41.google.com ([209.85.213.41]:48946)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQhSH-0002eq-BQ
	for grub-devel@gnu.org; Sun, 29 May 2011 10:59:01 -0400
Received: by ywa1 with SMTP id 1so1672371ywa.0
	for <grub-devel@gnu.org>; Sun, 29 May 2011 07:59:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=BHY2fmiJaL3r1TfhH3kJ7XJbToizs/0O1mgzutn9pd0=;
	b=AGhUx6Qu64uwo4DoQ5XV4LPJi8tF3TSUWoVUKl0pBEfBWujHAp4o5/S2YZ5hH8QTJh
	Nvn+ZhbcFk0q384XQD5EcbO25lxWk2UDj6q1f2D5xXggJHSPyx1bTE1WuLRSRuJdc82I
	UPkHy9Vsbn3GNCIscUxEvDb/hh7gw7l3xIV8g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=D+LRyphCSwgmuF2WLJHC6MokA8Aeyzs+D1kSK6T9IvgGenJFhb3ZnbMzQNYAPn0H6F
	LHGafGS3IS5TzkbvBLxPTzOioMgeiI0Bfv7cgIWcbJHlgjEPJMBiCetK81UyeQI0EO7j
	3SCYFNDjjW1WRal99U5tjInQXF9/+94oxoaO0=
Received: by 10.236.76.198 with SMTP id b46mr4856395yhe.268.1306681140289;
	Sun, 29 May 2011 07:59:00 -0700 (PDT)
Received: from [192.168.0.75] (cpe-72-181-111-242.satx.res.rr.com
	[72.181.111.242])
	by mx.google.com with ESMTPS id i46sm1835633yhk.62.2011.05.29.07.58.59
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 May 2011 07:58:59 -0700 (PDT)
Message-ID: <4DE25F32.80205@gmail.com>
Date: Sun, 29 May 2011 09:58:58 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Change download URL on grub web site
References: <BANLkTinGQ2oTAGjyNFH5_m8zAf5DxOY+QQ@mail.gmail.com>
In-Reply-To: <BANLkTinGQ2oTAGjyNFH5_m8zAf5DxOY+QQ@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.41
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
X-List-Received-Date: Sun, 29 May 2011 14:59:03 -0000

Metatech wrote:
> Hello,
> 
> Please change the download URL for grub.
> On page
> http://www.gnu.org/software/grub/grub-download.en.html
> it still links to
> ftp://alpha.gnu.org/gnu/grub/
> and it should now point to the new URL :
> ftp://ftp.gnu.org/gnu/grub/

OK, done.  Thanks for the reminder.
   -- Bruce

