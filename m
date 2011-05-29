Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QQk0O-0006ij-Ez
	for mharc-grub-devel@gnu.org; Sun, 29 May 2011 13:42:24 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33525)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQk0M-0006id-JB
	for grub-devel@gnu.org; Sun, 29 May 2011 13:42:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQk0L-0008TG-FY
	for grub-devel@gnu.org; Sun, 29 May 2011 13:42:22 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:44729)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1QQk0L-0008TC-Bj
	for grub-devel@gnu.org; Sun, 29 May 2011 13:42:21 -0400
Received: by yxt33 with SMTP id 33so1673419yxt.0
	for <grub-devel@gnu.org>; Sun, 29 May 2011 10:42:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:message-id:date:from:user-agent:mime-version:to
	:subject:content-type:content-transfer-encoding;
	bh=7c605/5PLwZh+42zT5E29dMSvuofB45lewfiFEhcLJU=;
	b=asmYyu6dnF1BapgN5vrgJVls+uBNUen4vKbUMO7gCl4/fCKBEU+CSVQ88c/Gfs0pF3
	Tyll9VHigZ+7CzIW4n8xzQiskeac9Urxwtxce8mm8+Qzj+2pbHhigrZ129CkxypobbVP
	EGt7i2xqJTqq82Hh9RFXnaSoX3QsmA6RLnZvM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=kp6WouOT6rxUw4T9qJQh8ibyC7rKKr3j0hs6lD75hhEqsOZ6Et8ARhaDtHD1MK/bUz
	8FZFKJhZlj9D3H8Ff51C+Qy9c11rE/Kx49XVXEMrbdbUCNuLomkxUhG4Rg0QtIRjPC01
	Y4euwHnwbUf6/iojrp9GgiIzCXDGez7wlSkUM=
Received: by 10.236.78.162 with SMTP id g22mr5390423yhe.314.1306690939713;
	Sun, 29 May 2011 10:42:19 -0700 (PDT)
Received: from [192.168.0.75] (cpe-72-181-111-242.satx.res.rr.com
	[72.181.111.242])
	by mx.google.com with ESMTPS id d50sm1806189yhh.52.2011.05.29.10.42.19
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sun, 29 May 2011 10:42:19 -0700 (PDT)
Message-ID: <4DE2857A.5020700@gmail.com>
Date: Sun, 29 May 2011 12:42:18 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Minor GRUB manul issue
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.213.169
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
X-List-Received-Date: Sun, 29 May 2011 17:42:23 -0000

http://www.gnu.org/software/grub/manual/grub.html#Obtaining-and-Building-GRUB

Needs to be updated for new GRUB location.

s/alpha/ftp/ in two places.

   -- Bruce

