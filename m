Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDmaP-0000Ck-63
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2007 15:31:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDmaN-0000CF-O5
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:31:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDmaM-0000BW-3N
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:31:51 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDmaL-0000BG-IN
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:31:49 -0400
Received: from wr-out-0506.google.com ([64.233.184.237])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <julien.ranc@gmail.com>) id 1IDmaL-00083p-7r
	for grub-devel@gnu.org; Wed, 25 Jul 2007 15:31:49 -0400
Received: by wr-out-0506.google.com with SMTP id 55so218435wri
	for <grub-devel@gnu.org>; Wed, 25 Jul 2007 12:31:48 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	b=spgzPysNKJBL6w0Qw0zS5VaENiR2vGWtJ1SUqJwJ9ugIlOKMmR8khsUM3hWlvdPzZAPpazz0fjQvpcnaFNLpKBdw8HeBZNF90K8si0rHot02x+uWElj508vq2TFdm81BWpFaci/lLir3MnKWDl3m+vhcai80IAEfk8u3tsUEWQQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=tlbdqaUncZ9QWpK2cgeiB45zO049Uy9zO3nzrr8D7lx8PtMBgpHBC0WwSOpbtLYfDMo59HKrHOsDVKw8TBH9x/y4ciU3K5OwQFdDwNDf+EBhWQxGOLYvTI1ypRk5ux5XrlDHRgcLQecYZ9JsodlxtmSzcO4IsyLfrshPtxRRuVY=
Received: by 10.142.156.2 with SMTP id d2mr3140wfe.1185391907800;
	Wed, 25 Jul 2007 12:31:47 -0700 (PDT)
Received: by 10.143.39.15 with HTTP; Wed, 25 Jul 2007 12:31:47 -0700 (PDT)
Message-ID: <ed88bdf20707251231u3a7940d5we6c28ca98494d8c3@mail.gmail.com>
Date: Wed, 25 Jul 2007 21:31:47 +0200
From: "Julien Ranc" <julien.ranc@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_180268_15920100.1185391907796"
X-detected-kernel: Linux 2.4-2.6 (Google crawlbot)
Subject: Grub2 does not compile anymore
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
X-List-Received-Date: Wed, 25 Jul 2007 19:31:51 -0000

------=_Part_180268_15920100.1185391907796
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

Since last commit to the CVS by Jerone, Grub2 does not compile, at least for
i386-pc target :

The file multiboot.h is expected to be in the include/grub/machine/
directory (which is for me include/grub/i386/pc), but is in include/ and
include/grub.
Copying the file in the good directory corrects the problem.

Thanks to nyu on IRC for helping me with that.

-- 
Julien RANC
julien.ranc@gmail.com

------=_Part_180268_15920100.1185391907796
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,<br><br>Since last commit to the CVS by Jerone, Grub2 does not compile, at least for i386-pc target :<br><br>The file multiboot.h is expected to be in the include/grub/machine/ directory (which is for me include/grub/i386/pc), but is in include/ and include/grub.
<br>Copying the file in the good directory corrects the problem.<br><br>Thanks to nyu on IRC for helping me with that.<br clear="all"><br>-- <br>Julien RANC<br><a href="mailto:julien.ranc@gmail.com">julien.ranc@gmail.com</a>


------=_Part_180268_15920100.1185391907796--


