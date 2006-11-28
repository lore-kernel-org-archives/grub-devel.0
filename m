Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Goqek-0001Dk-CG
	for mharc-grub-devel@gnu.org; Mon, 27 Nov 2006 19:17:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Goqei-0001DC-7T
	for grub-devel@gnu.org; Mon, 27 Nov 2006 19:17:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Goqee-0001Cn-Ne
	for grub-devel@gnu.org; Mon, 27 Nov 2006 19:16:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Goqee-0001Ck-L4
	for grub-devel@gnu.org; Mon, 27 Nov 2006 19:16:56 -0500
Received: from [64.233.182.187] (helo=nf-out-0910.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1Goqee-00012i-5z
	for grub-devel@gnu.org; Mon, 27 Nov 2006 19:16:56 -0500
Received: by nf-out-0910.google.com with SMTP id d4so2411183nfe
	for <grub-devel@gnu.org>; Mon, 27 Nov 2006 16:16:54 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=kWkmhkHuG+sv8RoIK9ZhMtVKEzUcKxnjhHwuXYOEbkUC1CFT6uk4K+tMeBkR5dYSOBnokG/0LVF/WFMkA36Mdl1E2emw6NRFhqtX8mv59DWxXBApiVH2aORq7MkaTpVKKnhIQ8CX9V8eYLGly74n9A999mvotP3/YAW45Zk8meI=
Received: by 10.49.68.20 with SMTP id v20mr3740037nfk.1164673014533;
	Mon, 27 Nov 2006 16:16:54 -0800 (PST)
Received: by 10.49.87.17 with HTTP; Mon, 27 Nov 2006 16:16:54 -0800 (PST)
Message-ID: <212696550611271616g3e821dcfkfe651ed1695d02ea@mail.gmail.com>
Date: Mon, 27 Nov 2006 19:16:54 -0500
From: "zhihang wang" <zhihang.wang@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_14009_25955716.1164673014388"
Subject: when I install grub on ubuntu ,why I get the following error?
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
X-List-Received-Date: Tue, 28 Nov 2006 00:17:00 -0000

------=_Part_14009_25955716.1164673014388
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

sudo grub-install /dev/hda --modules=ext2 --root-directory=/boot
grub-probefs: error: Cannot get the real path of `/dev/fd0'
grub-setup: error: Cannot get the real path of `/dev/fd0'

I boot my pc from my flash disk.

-- 
Best Regards
zhihang wang

------=_Part_14009_25955716.1164673014388
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

sudo grub-install /dev/hda --modules=ext2 --root-directory=/boot<br>grub-probefs: error: Cannot get the real path of `/dev/fd0'<br>grub-setup: error: Cannot get the real path of `/dev/fd0'<br><br>I boot my pc from my flash disk.
<br clear="all"><br>-- <br>Best Regards<br>zhihang wang

------=_Part_14009_25955716.1164673014388--


