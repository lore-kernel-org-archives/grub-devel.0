Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkbBd-0006R2-JA
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 06:11:01 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkbBZ-0006Oc-Nr
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:10:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkbBU-0006M1-TW
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:10:57 -0400
Received: from [199.232.76.173] (port=36957 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkbBU-0006Lp-LM
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:10:52 -0400
Received: from mail-px0-f202.google.com ([209.85.216.202]:53315)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MkbBU-0008JY-9t
	for grub-devel@gnu.org; Mon, 07 Sep 2009 06:10:52 -0400
Received: by pxi40 with SMTP id 40so2580703pxi.5
	for <grub-devel@gnu.org>; Mon, 07 Sep 2009 03:10:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=jCvh9Dr/G3y+nNn+j4OGl3ZO6O9YWL6e2PbeV5EIHLg=;
	b=CQD5y0re/daXnKqYPOa2NnMPxRilDDdYvfxi2bh30K+F9G+kE6iColHWJq8iSwFebZ
	ZzBEGtb7gvXYF57FZ/bo5SjZi4L1To4qYRJ2weViunqVSROdlfgGuOGTggA8sD6MgaCk
	5eWSNYHTdzOS4PHsVa2KmkirB2HMhxyJuwcpA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=ujFmg8kJfJkjB13PdP5wkpZq6KzCTqsxvtYkuEUTUaiQM52mZgykuuFafG8t9qISXy
	PVHBbSrgKU4yoBJ0uxSvvRGnCw1p3kiPVy+lS3caWxzA7KdZEmUYmhAuF6sXv522yHFi
	MscI/qYsFhilmAR8FQC2OLujFOZSMSxy2/lvk=
MIME-Version: 1.0
Received: by 10.141.52.15 with SMTP id e15mr3353298rvk.219.1252318250073; Mon, 
	07 Sep 2009 03:10:50 -0700 (PDT)
Date: Mon, 7 Sep 2009 18:10:50 +0800
Message-ID: <ca0f59980909070310x697701d0y5e3de7d5dd8783c8@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [GITGRUB] New menu interface (second draft)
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
X-List-Received-Date: Mon, 07 Sep 2009 10:10:58 -0000

Hi,

After considering the discussion of first post, I come up with the
second draft for new menu interface implementation.

First, the basic drawing unit is now region, there are four types:

text
Single line of text, have alignment attribute.

image
An image, have scaling and alignment attribute.

rect
A rectangle area filled with background color.

viewport
A viewport in the container box. This is used for strolling.

The whole ui are composed of the above regions, components add their
drawing regions to a global tree which handles region updates for
them.

One of the shortcoming of Colin's graphic patch is that the update
process is not optimized. The screen flickers a lot without double
buffer. Double buffer eats up a lot of memory, which is a problem in
platforms like OpenFirmware. And even with double buffer, the
redrawing process takes time and response is quite slow. The new menu
interface split ui into small regions which uses different update
strategy, and redraw only the necessary regions.

Component is the basic unit for interaction. Each component has a flag
that indicate if it can receive input focus. The last component with
input focus will be the current input, you can use a hotkey like
ctrl-tab to switch to other component.

Some of the components:

label
Text label, it consist of text region.

image
Image, it consist of image region.

frame
Window frame. This is normally used by other component to draw the
border, it consist of multiple image and/or rect region.

panel
Layout manager. It can have a scrollbar when the actual content is
bigger than the window size. it consist of viewport region.

text
Multi-line text box. It has a frame and a text box in the center.

edit
Single line edit box. It has a frame and an edit box in the center.
Has input focus.

menu
Menu box. It has a frame, a panel for layout control, and multiple
menu items. Has input focus.

term
Terminal emulator. It has a frame and a two dimension edit box in the
center. Has input focus.

---
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


