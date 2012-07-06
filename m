Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SnBqG-000861-ID
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2012 12:57:16 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36637)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pabloctrujillov@gmail.com>) id 1SnBqD-00085s-Rv
	for Grub-devel@gnu.org; Fri, 06 Jul 2012 12:57:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pabloctrujillov@gmail.com>) id 1SnBqC-0005pB-8E
	for Grub-devel@gnu.org; Fri, 06 Jul 2012 12:57:13 -0400
Received: from mail-wg0-f49.google.com ([74.125.82.49]:54419)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pabloctrujillov@gmail.com>) id 1SnBqB-0005ox-VP
	for Grub-devel@gnu.org; Fri, 06 Jul 2012 12:57:12 -0400
Received: by wgbds1 with SMTP id ds1so6827917wgb.30
	for <Grub-devel@gnu.org>; Fri, 06 Jul 2012 09:57:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=OBmTAQa4tZXiYOaAiDm5IrcBac5872MuCXOAfdVQFfY=;
	b=DInF4eD/5I+4ABTdKTYdWVL+La0D4rjNRUfr0e0iewt/nbKoE+pPEAsVSyPBlgGSpr
	FAGj8uOf5bbysIpyAhVN7Ch18U1NmuW0vUtY+61BB9fEcYLw3QtnYHqcVHaErQ/F6AQo
	fxSUQjVtjXUmUWS8oWltBYmPQWmCRlVEu/4q2XiEW+AQoPshdeB37a1fhDGtNWwtXY8E
	58wfh0heKjHVdbITQuVRxSfYM2nivJqYaDvgoWbIXPuDdEXG2TFS67ar/1k0Oxg71oZP
	vkWGzL1cJlUUzOfHwjIctGcWf8sZGdhNivfnfJudtDMgQKlZYEdcS5M406eBUE7WHUvt
	tRLw==
MIME-Version: 1.0
Received: by 10.216.144.69 with SMTP id m47mr11602463wej.86.1341593829126;
	Fri, 06 Jul 2012 09:57:09 -0700 (PDT)
Received: by 10.216.36.149 with HTTP; Fri, 6 Jul 2012 09:57:09 -0700 (PDT)
Date: Fri, 6 Jul 2012 11:57:09 -0500
Message-ID: <CAPnd6cOApcmS1Xkn21jCCN87HdJnDtsXR8yca-DT0LbFH+Of6Q@mail.gmail.com>
Subject: 
From: Pablo Trujillo <pabloctrujillov@gmail.com>
To: Grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 74.125.82.49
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
X-List-Received-Date: Fri, 06 Jul 2012 16:57:15 -0000

Hi all,

I've no idea if this is posible with grub, i hope you can help me:

I need to parse tha output from the command lspci and take some
considerations to boot diferents kernels

it is posible to get something similar to grep or wak in grub?

thankyou

-- 
# Pablus
Linux User 517003

