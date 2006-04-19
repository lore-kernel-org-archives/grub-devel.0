Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FW9lk-0005Ph-Bq
	for mharc-grub-devel@gnu.org; Wed, 19 Apr 2006 06:18:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FW9li-0005Ov-Vd
	for grub-devel@gnu.org; Wed, 19 Apr 2006 06:18:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FW9lf-0005Np-F7
	for grub-devel@gnu.org; Wed, 19 Apr 2006 06:18:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FW9lf-0005Ng-6x
	for grub-devel@gnu.org; Wed, 19 Apr 2006 06:18:39 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FW9mk-0007yy-1e
	for grub-devel@gnu.org; Wed, 19 Apr 2006 06:19:46 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 42CDC3C00628E
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 13:34:52 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 26E523C00628A
	for <grub-devel@gnu.org>; Wed, 19 Apr 2006 13:34:49 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: grub-devel@gnu.org
Date: Wed, 19 Apr 2006 12:18:51 +0200
User-Agent: KMail/1.8.2
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200604191218.51992.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.495412, version=0.17.2
Subject: how menu interface code should be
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
X-List-Received-Date: Wed, 19 Apr 2006 10:18:43 -0000

Here is my idea about how the menu code should be rewritten.

We are planning to have at least two different menu interfaces: one is based 
on text, and the other is based on graphics. They will have to be a bit 
separate, because the logic of the view is not the same. It might be possible 
to use the same code with a kind of style/theme, but I'm not sure if it is 
feasible.

Anyway, we need to define what part can be shared and what not. In this 
context, the good model would be the so-called MVC (Model-View-Controller), 
which has been used in the area of GUI for long, and also for web 
applications these days. For those who are not familiar with this concept, I 
describe how I interpret it in the context of GRUB:

Model -- the data structure of the menu interface, and the manipulation of the 
data. For example, how to get a next entry and how to boot current entry 
would be good examples.

View -- the rendering or view of the menu data. This should be trivial.

Controller -- the user actions on the menu interface. For example, inputting a 
key and moving a mouse cursor would be good examples.

What's bad with the current code is that we do not distinguish Model from 
View. So if one wants to implement a new appearance of the menu, nearly 
everything must rewritten or duplicated.

I believe that the following would be the best:

- Define data structures. The current design may be reusable.

- Write data access/manipulation code as a Model. Define the API precisely.

- Write the rendering code as a view. Define the API precisely to get feedback 
from other components. This code must not access the data directly, but use 
the API of the Model.

- Write the Controller. This should be trivial once the Model is defined well.

The distinction between View and Controller might not be very important for 
us, but I think it would be nice to keep this in mind.

The advantage with this approach is the modularity. For example, if you want 
to implement a very different graphics interface, you would only have to 
implement the View part. If you want to add support for a touch panel, you 
would only have to implement the Controller part. In other words, the menu 
would be pluggable.

Okuji


